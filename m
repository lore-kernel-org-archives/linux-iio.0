Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619592;
	b=fMXc3xeYuDIAusEYTaK2rkU6w+wMb9xiagz94p4XZd2p1W4lqzyS/DzHNl3TLu8VF8aK
	 j7X0yMYgz1Cum+8/Vtza6IjcFR1zl8DGOAM3dzX9AvIv43eH2CuaCocR70ifC5noA0zd7
	 Sq5ATx/CplX1pONErZkS3GNf/2/g4/1wttjMF5DHNcahIePzrx6wUd8cG/PFAUFjdV7ih
	 HJ5DAHZQXgB/UaSuAjPKirz1mOI5jy2wjTL3KIShRPthPGvxTTZfDsgdLTzhqf0a84WQk
	 g5qKdwyeUqe7I1z7cjVdOQhPQjY5iGOL7cMuAPWxK6UlPgMEceiAsEKaIA6f1iMO2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619592;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=73jIZtTOQhc111lMdXfIyEHUTWcec+4fARNy8i9zgLU=;
	b=fgH9e1EMbs85P4bLnikgk7ARQ36grGSNZ5yCik0QuLQoNuY2JPlqD4Vg2ZLfyDGoeTbn
	 5wM8ss0zI20g2xgP18yS97RYdPid3yJ7eDS82PbnSqAXJrDJpiIIG0BupszLNOnt3/Kpw
	 Rf0lISb/2CzrgUT16DVuGnKhJ4fDalhyCRRXi4xGcIfVdvBhi4umqbDf0CYy1dET+yYAG
	 6jsIv0CRs4jLy4eDA0hdXvw6Gbbi3G2pQyOMHBmT9VD59LV0CX+HAE2yU7pdPwbkAbBHm
	 WDXGbjyKl2ig4UDQxPcKJNoPu11m8ReSFEKOMzF1P3fVdKXtNtrG9hNQZ78F5TIB3bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="3/8P5RGx";
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704C0606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 18:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=3/8P5RGx
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id ecnJxP1U0X1kwecyOxIjJ1; Fri, 18 Dec 2026 18:46:32 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ecyNxbnaYdTimecyNxzSL6; Fri, 18 Dec 2026 18:46:31 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b257f87
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=SOZUibo-Ad0WloDZajsA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=73jIZtTOQhc111lMdXfIyEHUTWcec+4fARNy8i9zgLU=; b=3/8P5RGxHc2NQZqg577rWXS+Bc
	Cye/454WVIanXZ1vfp/4xL/bSu0FJtMwntZ3mwHghiWtuLMMi6Nj9heAsgXPZURTw85f9YZsqyLX+
	ZYvKCJWchPyyn8lIkGAv5ubLaM3RKQ0QA3teP593ehKzsPqh1Am8n7wrbnkh4VBcKyG4M3hiBwtQE
	F5khDfQMkcG3eSLSkD6yFzOhDd6ajnBsN7uLWx1E0pTPK8qyGZ7uVnN4Ngq7dIl0IXES8t64NhRh6
	W5B3PQjDFNj+tumrCs6sCdFcX198SytKjwnJN96qc8nzkoOxmN8P8uIWcKeXoVQqAamOGAbnAK6Ie
	s9f5BeOA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56538 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xecyN-00000001aF5-0o3e;
	Sat, 19 Dec 2026 00:16:31 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC/RFT PATCH 0/3] hwmon: (core) Add IIO subsystem registration support (HWMON_C_REGISTER_IIO)
Date: Fri, 18 Dec 2026 10:46:27 -0800
Message-ID: <20261218184630.3957362-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xecyN-00000001aF5-0o3e
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56538
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 26
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDaX89c5d8eA4bQ5hEOAlAamTmZ9/zyKuXYfg/jvDDE2ndySC5zatdUMiBGLqvBYVdt+MJ4sI/cLsL0sFeAAYYsvOz1tw4mb5rgJWujmW8swWcHT5GJm
 XOCHAkEdYEDSx02g1rKVz5S4SvRpiweiNeTIZgoVO8eD8Uq7PByAiP+2QX8BdpnVJbvZtSqAb0KgX3BmwxmGPsWqCtUhV0eV9SxXeObO6nOJqM2Dy1Remuyi

The hardware monitoring core supports HWMON_C_REGISTER_TZ to allow drivers
using the with-info API to automatically register temperature sensors with
the thermal subsystem. This series adds the analogous HWMON_C_REGISTER_IIO
flag so hardware monitoring drivers can automatically register supported
sensors with the Industrial I/O (IIO) subsystem.

When CONFIG_HWMON_IIO is enabled (selecting IIO_BUFFER and
IIO_TRIGGERED_BUFFER) and a driver sets HWMON_C_REGISTER_IIO in its
hwmon_chip configuration, the hwmon core registers a corresponding IIO
device attached to the parent device and cleans it up via devm when the
hwmon device is unregistered.

Functionality mapped between hwmon and IIO:
- Sensor channels and units:
  * hwmon_temp -> IIO_TEMP (processed, milli-degrees C)
  * hwmon_in -> IIO_VOLTAGE (processed, mV)
  * hwmon_curr -> IIO_CURRENT (processed, mA)
  * hwmon_humidity -> IIO_HUMIDITYRELATIVE (processed, milli-%RH)
  * hwmon_power -> IIO_POWER (raw in uW with shared-by-type scale 1/1000)
  * hwmon_energy / hwmon_energy64 -> IIO_ENERGY (raw in uJ with
    shared-by-type scale 1/1000000, merging split energy/energy64
    descriptors onto a single IIO channel)
  Non-IIO types (fan, pwm, intrusion) and channels hidden by ops->is_visible
  are skipped; if no IIO-mappable channels remain, no IIO device is created.
- Channel attributes: input, average (mean_raw), highest/lowest
  (peak_raw/trough_raw, with power falling back from input_* to average_*),
  enable (en), temp*_offset (calibbias), power*_average_interval
  (integration_time in seconds), *_label (read_label), and datasheet_name
  for in-kernel iio_map consumers.
- Chip attributes: update_interval_us / update_interval
  (sampling_frequency in Hz) and samples / per-type *_samples
  (oversampling_ratio).
- Thresholds, hysteresis, and events: rising (max/crit/emergency/cap/
  average_max) and falling (min/lcrit/lemergency/average_min) thresholds
  with hysteresis converted between absolute hwmon values and relative IIO
  deltas (except power*_cap_hyst, which is already relative), plus alarm and
  fault notifications forwarded from hwmon_notify_event() via
  iio_push_event().
- Triggered buffers: automatically registered with an IIO_CHAN_SOFT_TIMESTAMP
  channel whenever at least one channel provides input or average readings.

Patch breakdown:
1. Introduce hwmon_has_chip_config() to scan all hwmon_chip entries instead
   of assuming flags are only in chip->info[0]->config[0], use it for
   HWMON_C_REGISTER_TZ and HWMON_C_PEC, start scanning thermal sensors from
   index 0, and drop the unnecessary hdev->of_node and chip->ops->read
   checks from HWMON_C_PEC.
2. Rename drivers/hwmon/hwmon.c to drivers/hwmon/hwmon_core.c and switch
   hwmon.o to a composite build target (no functional change) to keep the
   subsequent functional diff easy to review and avoid circular module
   dependencies.
3. Add HWMON_C_REGISTER_IIO, CONFIG_HWMON_IIO, internal drivers/hwmon/hwmon.h,
   the IIO bridge in drivers/hwmon/hwmon_iio.c, the hooks in hwmon_core.c,
   and kernel API documentation.

Testing and tooling notes:
- Compile-tested with "make W=1" across an 8-case Kconfig matrix on x86_64
  (built-in and modular combinations of HWMON, IIO, and HWMON_IIO, verifying
  HWMON_IIO is blocked when HWMON=y and IIO=m) and on 32-bit i386 (verifying
  no warnings and no 64-bit soft-division helpers).
- Runtime-tested in UML via a temporary KUnit test suite (6 subtests) with
  CONFIG_DEBUG_SPINLOCK=y, CONFIG_PROVE_LOCKING=y, CONFIG_KASAN=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, and CONFIG_DEBUG_LIST=y, exercising
  registration/unregistration, all 6 sensor types, unit conversions, 64-bit
  values, energy/energy64 merging, thresholds and hysteresis conversions,
  hwmon_notify_event() (including on non-IIO devices), in-kernel consumer
  APIs, and triggered buffer capture via iio_channel_get_all_cb() +
  iio_trigger_poll_nested().
- Verified with "scripts/checkpatch.pl --strict".
- Not tested against userspace /dev/iio:deviceX event chardev reads or on
  physical hardware; sparse was not run.
- The implementation, tests, and this cover letter were drafted with the
  assistance of an AI coding assistant (Gemini) and reviewed prior to
  submission.

Patch overview:

  hwmon: (core) Add hwmon_has_chip_config() and decouple HWMON_C_PEC from OF/read
  hwmon: (core) Rename hwmon.c to hwmon_core.c
  hwmon: (core) Add IIO subsystem registration support (HWMON_C_REGISTER_IIO)

 Documentation/hwmon/hwmon-kernel-api.rst |   65 +-
 drivers/hwmon/Kconfig                    |   12 +
 drivers/hwmon/Makefile                   |    2 +
 drivers/hwmon/hwmon.h                    |   54 +
 drivers/hwmon/{hwmon.c => hwmon_core.c}  |   65 +-
 drivers/hwmon/hwmon_iio.c                | 1641 ++++++++++++++++++++++++++++++
 include/linux/hwmon.h                    |    2 +
 7 files changed, 1803 insertions(+), 38 deletions(-)
