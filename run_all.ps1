param(
    [string]$Compiler = "gcc"
)

$ErrorActionPreference = "Stop"

$buildDir = Join-Path $PSScriptRoot "build"
if (-not (Test-Path $buildDir)) {
    New-Item -ItemType Directory -Path $buildDir | Out-Null
}

if (-not (Get-Command $Compiler -ErrorAction SilentlyContinue)) {
    Write-Host "Compiler not found: $Compiler"
    Write-Host "Install GCC (MinGW) or set -Compiler to another C compiler."
    exit 1
}

$items = @(
    @{ Name = "01_hello_world"; Sources = @("01_basics/01_hello_world.c") },
    @{ Name = "02_io_basics"; Sources = @("01_basics/02_io_basics.c") },
    @{ Name = "09_ascii_code"; Sources = @("01_basics/09_ascii_code.c") },
    @{ Name = "03_variable_declaration_init"; Sources = @("02_data_types/03_variable_declaration_init.c") },
    @{ Name = "04_integer_datatype"; Sources = @("02_data_types/04_integer_datatype.c") },
    @{ Name = "05_floating_point_datatype"; Sources = @("02_data_types/05_floating_point_datatype.c") },
    @{ Name = "06_type_alias_typedef_define"; Sources = @("02_data_types/06_type_alias_typedef_define.c") },
    @{ Name = "07_constants"; Sources = @("02_data_types/07_constants.c") },
    @{ Name = "08_void_datatype"; Sources = @("02_data_types/08_void_datatype.c") },
    @{ Name = "10_conditionals"; Sources = @("03_control_flow/10_conditionals.c") },
    @{ Name = "11_switch_case"; Sources = @("03_control_flow/11_switch_case.c") },
    @{ Name = "12_loops"; Sources = @("03_control_flow/12_loops.c") },
    @{ Name = "13_control_statement_goto"; Sources = @("03_control_flow/13_control_statement_goto.c") },
    @{ Name = "14_misc_operators"; Sources = @("04_operators/14_misc_operators.c") },
    @{ Name = "15_functions"; Sources = @("05_functions/15_functions.c") },
    @{ Name = "16_function_arguments"; Sources = @("05_functions/16_function_arguments.c") },
    @{ Name = "17_arrays"; Sources = @("06_arrays_strings/17_arrays.c") },
    @{ Name = "18_multi_dimension_array"; Sources = @("06_arrays_strings/18_multi_dimension_array.c") },
    @{ Name = "19_array_pointers"; Sources = @("06_arrays_strings/19_array_pointers.c") },
    @{ Name = "20_strings"; Sources = @("06_arrays_strings/20_strings.c") },
    @{ Name = "21_string_functions"; Sources = @("06_arrays_strings/21_string_functions.c") },
    @{ Name = "22_pointers"; Sources = @("07_pointers/22_pointers.c") },
    @{ Name = "23_pointers_of_pointers"; Sources = @("07_pointers/23_pointers_of_pointers.c") },
    @{ Name = "24_pointers_to_function"; Sources = @("07_pointers/24_pointers_to_function.c") },
    @{ Name = "25_scope_types"; Sources = @("08_scope_storage/25_scope_types.c") },
    @{ Name = "26_nested_scope"; Sources = @("08_scope_storage/26_nested_scope.c") },
    @{ Name = "27_storage_class"; Sources = @("08_scope_storage/27_storage_class.c") },
    @{ Name = "28_auto_keyword"; Sources = @("08_scope_storage/28_auto_keyword.c") },
    @{ Name = "29_extern"; Sources = @("08_scope_storage/29_extern.c", "08_scope_storage/30_extern_sub.c") },
    @{ Name = "31_structures"; Sources = @("09_structures_unions/31_structures.c") },
    @{ Name = "32_struct_bitwise"; Sources = @("09_structures_unions/32_struct_bitwise.c") },
    @{ Name = "33_union_type"; Sources = @("09_structures_unions/33_union_type.c") },
    @{ Name = "34_preprocessor_new"; Sources = @("10_preprocessor_as_new/34_preprocessor_new.c") },
    @{ Name = "35_file_io_new"; Sources = @("11_io_files_as_new/35_file_io_new.c") },
    @{ Name = "36_formatted_io_new"; Sources = @("11_io_files_as_new/36_formatted_io_new.c") },
    @{ Name = "37_dynamic_memory_new"; Sources = @("12_memory_as_new/37_dynamic_memory_new.c") },
    @{ Name = "38_safe_strings_new"; Sources = @("13_strings_as_new/38_safe_strings_new.c") },
    @{ Name = "39_const_pointers_new"; Sources = @("14_pointers_as_new/39_const_pointers_new.c") },
    @{ Name = "40_pointer_arithmetic_new"; Sources = @("14_pointers_as_new/40_pointer_arithmetic_new.c") },
    @{ Name = "41_enum_bool_size_t_new"; Sources = @("15_type_system_as_new/41_enum_bool_size_t_new.c") },
    @{ Name = "42_qualifiers_new"; Sources = @("15_type_system_as_new/42_qualifiers_new.c") },
    @{ Name = "43_bitwise_ops_new"; Sources = @("16_bitwise_as_new/43_bitwise_ops_new.c") },
    @{ Name = "44_padding_alignment_new"; Sources = @("17_structs_unions_as_new/44_padding_alignment_new.c") },
    @{ Name = "45_function_pointers_new"; Sources = @("18_functions_as_new/45_function_pointers_new.c") },
    @{ Name = "46_recursion_new"; Sources = @("19_recursion_as_new/46_recursion_new.c") },
    @{ Name = "47_args_new"; Sources = @("20_cli_build_as_new/47_args_new.c") },
    @{ Name = "48_build_headers_new"; Sources = @("20_cli_build_as_new/48_build_headers_new.c") },
    @{ Name = "49_errno_new"; Sources = @("21_errors_as_new/49_errno_new.c") },
    @{ Name = "50_vla_new"; Sources = @("22_arrays_as_new/50_vla_new.c") },
    @{ Name = "51_memory_utils_new"; Sources = @("23_memory_as_new/51_memory_utils_new.c") },
    @{ Name = "54_memory_lifecycle_new"; Sources = @("23_memory_as_new/54_memory_lifecycle_new.c") },
    @{ Name = "55_memory_errors_new"; Sources = @("23_memory_as_new/55_memory_errors_new.c") },
    @{ Name = "52_custom_error_handling_new"; Sources = @("24_error_handling_as_new/52_custom_error_handling_new.c") },
    @{ Name = "53_assert_new"; Sources = @("25_assert_as_new/53_assert_new.c") },
    @{ Name = "56_headers_basics_new"; Sources = @("26_headers_as_new/56_headers_basics_new.c") },
    @{ Name = "57_include_guards_new"; Sources = @("26_headers_as_new/57_include_guards_new.c") },
    @{ Name = "58_use_headers_new"; Sources = @("26_headers_as_new/58_use_headers_new.c", "26_headers_as_new/58_math_utils_new.c") }
)

foreach ($item in $items) {
    $exePath = Join-Path $buildDir ($item.Name + ".exe")
    $sourcePaths = $item.Sources | ForEach-Object { Join-Path $PSScriptRoot $_ }

    Write-Host "Compiling $($item.Name)..."
    & $Compiler @sourcePaths -o $exePath
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Compilation failed for $($item.Name)."
        exit $LASTEXITCODE
    }

    Write-Host "Running $($item.Name)..."
    & $exePath
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Run failed for $($item.Name)."
        exit $LASTEXITCODE
    }

    Write-Host ""
}

Write-Host "All files compiled and ran successfully."
