/*
 * OCPP.Core - https://github.com/dallmann-consulting/OCPP.Core
 * Copyright (C) 2020-2025 dallmann consulting GmbH.
 * All Rights Reserved.
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */


using Microsoft.Extensions.Localization;
using OCPP.Core.Management.Models;

namespace OCPP.Core.Management
{
    /// <summary>
    /// offline-pl: display text for a connector status (Available, Occupied, Unavailable, Faulted, Undefined).
    /// The database and the server keep the original (English) values.
    /// </summary>
    public static class ConnectorStatusDisplay
    {
        public static string Text(string status, IStringLocalizer<SharedResource> localizer)
        {
            if (string.IsNullOrEmpty(status)) return status;
            LocalizedString text = localizer[$"ConnectorStatus_{status}"];
            return text.ResourceNotFound ? status : text.Value;
        }

        public static string Text(ConnectorStatusEnum status, IStringLocalizer<SharedResource> localizer)
        {
            return Text(status.ToString(), localizer);
        }
    }
}
