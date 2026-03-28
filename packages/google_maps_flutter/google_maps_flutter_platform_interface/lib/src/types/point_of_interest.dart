// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/foundation.dart' show immutable;

import 'types.dart';

/// Uniquely identifies a [PointOfInterest] among [GoogleMap] POIs.
@immutable
class PointOfInterestId extends MapsObjectId<PointOfInterest> {
  /// Creates an immutable identifier for a [PointOfInterest].
  const PointOfInterestId(super.value);
}

/// Represents a Point of Interest (POI) on a [GoogleMap].
@immutable
class PointOfInterest implements MapsObject<PointOfInterest> {
  /// Creates a [PointOfInterest].
  const PointOfInterest({
    required this.placeId,
    this.name = '',
    this.position = const LatLng(0.0, 0.0),
  });

  /// The unique identifier of this POI.
  final PointOfInterestId placeId;

  @override
  PointOfInterestId get mapsId => placeId;

  /// The geographic location of this POI.
  final LatLng position;

  /// The human-readable name of this POI as displayed on the map.
  final String name;

  /// Creates a copy of this [PointOfInterest] with the given fields replaced.
  PointOfInterest copyWith({
    PointOfInterestId? placeId,
    LatLng? position,
    String? name,
  }) {
    return PointOfInterest(
      placeId: placeId ?? this.placeId,
      position: position ?? this.position,
      name: name ?? this.name,
    );
  }

  @override
  PointOfInterest clone() => copyWith();

  @override
  Object toJson() {
    final json = <String, Object>{};

    void addIfPresent(String fieldName, Object? value) {
      if (value != null) {
        json[fieldName] = value;
      }
    }

    addIfPresent('placeId', placeId.value);
    addIfPresent('position', position.toJson());
    addIfPresent('name', name);
    return json;
  }

  @override
  String toString() =>
      'PointOfInterest(placeId: $placeId, name: $name, position: $position)';
}
