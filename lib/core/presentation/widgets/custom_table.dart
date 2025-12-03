import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:sacco_admin/core/size_config.dart';
import 'package:sacco_admin/core/utilities/colors.dart';

class CustomTable extends StatelessWidget {
  final List<PlutoColumn> columns;
  final List<PlutoRow> rows;
  final int pageSize;
  final bool showColumnFilter;
  final PlutoGridConfiguration configuration;
  final void Function(PlutoGridOnLoadedEvent)? onLoaded;
  final void Function(PlutoGridOnChangedEvent)? onChanged;
  final void Function(PlutoGridOnRowDoubleTapEvent)? onRowDoubleTap;
  final Function(PlutoGridOnSelectedEvent)? onSelected;

  const CustomTable(
      {Key? key,
      required this.columns,
      required this.rows,
      this.pageSize = 100,
      this.showColumnFilter = true,
      this.configuration = const PlutoGridConfiguration(),
      this.onLoaded,
      this.onChanged,
      this.onSelected,
      this.onRowDoubleTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final sc = SizeConfig(context: context);
    return SizedBox(
      width: double.infinity,
      child: PlutoGrid(
        columns: columns,
        rows: rows,
        onSelected: onSelected,
        onLoaded: (PlutoGridOnLoadedEvent event) {
          event.stateManager.setShowColumnFilter(showColumnFilter);
          event.stateManager.setShowColumnTitle(true);
          onLoaded?.call(event);
        },
        onRowDoubleTap: onRowDoubleTap,
        mode: PlutoGridMode.selectWithOneTap,
        onChanged: onChanged,
        rowColorCallback: (rowContext) =>
            // Add background color to odd-indexed rows
            rowContext.rowIdx.isOdd ? Colors.grey.shade100 : Colors.white,
        configuration: PlutoGridConfiguration(
          style: PlutoGridStyleConfig(
            // columnTextStyle: sc.body1Theme
            //     .copyWith(color: AppColors.landBlack, fontSize: 16),
            cellTextStyle:
                sc.body1Theme.copyWith(color: Colors.black, fontSize: 14),
            gridBorderColor: Colors.grey.shade100, // Remove grid lines
            borderColor: Colors.transparent, // Remove cell borders
            rowHeight: 45, // Adjust row height as needed
            columnHeight: 60, // Adjust column height to accommodate search bar
            enableRowColorAnimation: true, // Smooth row color transitions
            cellColorInReadOnlyState: Colors
                .transparent, // Optional: Remove background color for read-only cells
            defaultCellPadding: const EdgeInsets.all(8), // Adjust cell padding
          ),
          columnFilter: PlutoGridColumnFilterConfig(
            filters: const [
              ...FilterHelper.defaultFilters,
            ],
            resolveDefaultColumnFilter: (column, resolver) =>
                resolver<PlutoFilterTypeContains>() as PlutoFilterType,
          ),
        ),
        createFooter: (stateManager) {
          stateManager.setPageSize(pageSize, notify: false);
          return PlutoPagination(stateManager);
        },
      ),
    );
  }
}