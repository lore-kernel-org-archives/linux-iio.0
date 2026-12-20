Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790843;
	b=B5ZKIE8WpLKFp6UC0FyVCBrSsXVncSSQRhwlokW/ouOHH7FJjHrwPj1qQJLePVx5XnJ3
	 V0OVl0Ddsgzcku/DQX7biyTVHsutAE7QpkW/Du+xjm6sHKlbv5vQs/dnBukM0vVBiNPUS
	 44iN8jkQx2HfeC0UmnGO6YdxIpfjq5AcXPugL9sr0f4/XOAdht/BFH9y37svwMDGwhbA/
	 PcufkSTbaehbLO40tFgVHOcyL/YzdYDSi/amER0ztyg7Z6c3Mbgk/0iwkzoIt903tds12
	 rDnx+E828RNxhrHrYugC+cSu0YstuedzCBcjAlD6NbY2A9W3ZsY4jFGlt3a7MKB1WUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790843;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oomi53vklqrtJ+S2wDYaYsj7/hcmAW1vhSlHJ7+LctI=;
	b=KBeSDMb058q6wUyxFqy6ZJEOXC6tMBZ73QPX1YmeeqL2mU4kRPoE3j/TahUzV7Gp1ipP
	 NdR2n5FEBkwU6dpw3ApwXbPpCcgE16oF2fF64t57itxMqnFG2Ck8GqPSztrputDY4jeK+
	 elT3zFeoM2yZr4Yi22JZ6i3axk8i01Wq6a3jmLWVx0efr1ckz0EThIL1i4xidQC089JdO
	 Kh5oToX0r+Nv7KjEfZlaFhS2lNK7duIvcHNoG2tHzY9R0IRAcwg1meTCq6lllCHBECTHN
	 mga2oE4QEXzmkQVNpm8kQs32ApiS4EdJMRChOeKb9fCm2Et+Awqo0o3iZwXE4n6S0hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtY9pCas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D6C606A31A;
	Sun, 20 Dec 2026 18:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtY9pCas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982EB1F000D9;
	Sun, 20 Dec 2026 18:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790842;
	bh=oomi53vklqrtJ+S2wDYaYsj7/hcmAW1vhSlHJ7+LctI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EtY9pCas20i91HV8mVrTaKJeaF2fiXXH6uN6HJogDYS7bUpMo5MYuQvO8nz1mKGeK
	 dof62W3bTGzcnZp2yPiCFADgDnztse9AUoDV/guAGINppf72h9zr+JlNNSizAliiF+
	 Cw2CUwdgYaNtmYwLfAoObonYQUZXjgAl6zVM8bDX48mABdQ9WNNGnp8HsEtrm55bcI
	 qI/k+KJAdgFIoaNMR9K9MPzAS3mRFIan0AJAPS/7L8maPTX9Xp1Qr5Wn5nBKOopSQy
	 SJSF5Le0yk745vBZs4FYtEof03xDbvXoMgaz5o71QEZ+GlKmPjUM/YjF/EdP3WBJyx
	 IaPwCTE38vH2Q==
Date: Sun, 20 Dec 2026 18:20:29 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, Juan
 Yescas <jyescas@google.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Conor
 Dooley <conor.dooley@microchip.com>, Guenter Roeck <linux@roeck-us.net>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
Message-ID: <20261220182029.64e4080f@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 22:34:01 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> measures the power or current of up to eight of its buck converter and
> LDO outputs, and of three external rails sensed across shunt resistors,
> using a multiplexed 12-bit ADC, and accumulates the power samples.
>=20
> This series adds DT bindings, an IIO driver, and Pixel DT support for
> the power meters, providing:
>   * single-shot power and current readings for all regulator outputs
>     and the external rails described in DT, the voltage of the external
>     rails, and the battery voltage;
>   * a triggered buffer with up to eight inputs and the accumulated
>     energy of each buffered rail;
>   * hwmon support through iio-hwmon nodes in the Pixel DT.

There are some hints at possible reasons in here, but in general for
a device that is clearly meant for hardware monitoring, please add
some description of why an IIO driver makes more sense than a HWMON one.

Also, please +CC Hmwon list and maintainers. It is good to make sure
they are aware and accept the reasoning.  A few times we've made what
with hindsight were somewhat dubious decisions on this!

+CC Guenter.

Jonathan


>=20
> Some behaviour is not covered by the datasheets and was measured on
> oriole and raven; the driver patches have the details:
>   * The PMIC sample clocks are several percent off nominal (between
>     -5.9 % and +7.7 % on the six PMICs of two oriole and one raven), so
>     the energy uses the sample counter and the time between accumulator
>     snapshots instead of the nominal sample period.
>   * External rails read differently when only one external channel is
>     enabled, so all three are enabled whenever one is measured.
>   * The datasheets only give the maximum measurable shunt voltage as at
>     least 30 mV. The driver uses a 32.5 mV full scale, as the downstream
>     driver does; measurements against the battery fuel gauge favour at
>     least that.
>   * On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
>     undocumented 8-bit signed delta-sigma offset trim across registers
>     0xee[5:0] and 0xf1[7:6]; on oriole and raven each step shifts
>     non-zero external shunt current by about 1 LSB without affecting
>     voltages or internal rails. The driver applies the same offset on
>     probe and restores the original value on unbind and shutdown.
>=20
> lm-sensors shows the power, current and voltage of a rail with the
> rail's label and their units. A sensors.conf can name them differently
> where wanted, e.g.:
>=20
>   chip "iio_hwmon_s2mpg10-*"
>       label in1    "vsys_pwr_modem voltage"
>       label curr7  "vsys_pwr_modem current"
>       label power7 "vsys_pwr_modem power"
>=20
> Merging and dependencies:
>   * Patches 1-3 are the DT bindings. The MFD bindings in patches 2 and 3
>     reference the meter binding from patch 1.
>   * Patch 4 adds compatibles to the MFD meter cells. Until the DT has
>     the power-monitor nodes, the MFD core warns once per PMIC that it
>     failed to locate the node; nothing else changes at runtime.
>   * Patch 5 adds the IIO ABI documentation and patches 6-14 add the
>     driver incrementally (base S2MPG10 single-shot, external shunts,
>     DSM trim, sampling frequency, triggered buffer, energy, PM, chip
>     info, and S2MPG11). The driver includes the binding header from
>     patch 1, binds through the compatibles from patch 4 when present in
>     DT, and falls back to platform device IDs on older DTBs.
>   * Patches 15-18 describe the meters and hwmon nodes in the Pixel DT
>     and need the binding header from patch 1 to build.
>   One way to merge this: patches 1-14 through the MFD tree with acks
>   from the IIO and DT maintainers (or patches 1-4 through MFD as an
>   immutable branch for IIO), and patches 15-18 through the Samsung SoC
>   tree once the bindings are in linux-next.
>=20
> Runtime prerequisites sent separately:
>   * A fix for a NULL pointer dereference in iio_read_channel_label(),
>     found while testing unbinding with iio-hwmon [1].
>   * Two sec-acpm MFD regmap cache fixes: marking METER_CTRL2 volatile
>     (without which measurement data can be latched only once) and
>     switching the s2mpg1x regmaps to REGCACHE_FLAT_S (so failed ACPM
>     writes do not poison the cache) [2].
>=20
> Tested on oriole and raven: single-shot and buffered capture, energy
> against the sampled power at 62.5 to 1000 Hz, accumulator overflow
> handling over 20 minutes, device suspend and resume (pm_test=3Ddevices)
> with an active buffer, driver unbind and rebind with iio-hwmon
> consumers, KASAN, kmemleak, lockdep.
>=20
> Link: https://lore.kernel.org/r/20261209-iio-inkern-label-v2-1-93d6bb75ca=
0a@linaro.org [1]
> Link: https://lore.kernel.org/r/20261217-sec-acpm-fixes-v3-0-4eb28709fbfa=
@linaro.org [2]
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
> Changes in v2:
> - Split the sec-acpm MFD regmap cache fixes (METER_CTRL2 volatile and
>   REGCACHE_FLAT_S) out into a separate MFD fix series [2].
> - dt-bindings: iio: adc: samsung,s2mpg10-meter: present channel reg
>   values in hex in the binding and header, and explain why no fallback
>   compatible is used (Conor).
> - Collect Acked-by (Conor) on MFD bindings.
> - iio: ABI: also document in_powerY_sampling_frequency_available and
>   in_voltageY_sampling_frequency_available (dropped v1 Reviewed-by due
>   to the added entries).
> - iio: adc: s2mpg10-meter: split the driver into 9 incremental patches
>   starting from S2MPG10 single-shot support, shorten commit messages,
>   and group/trim includes per patch (Andy).
> - iio: adc: s2mpg10-meter: expose sampling_frequency via
>   info_mask_separate on all voltage, current, and power channels
>   instead of mixing shared_by_all and separate, and report read-only
>   min(int_rate, ext_rate) on external power channels (Sashiko).
> - iio: adc: s2mpg10-meter: prevent restarting the meter or re-queuing
>   delayed work after .shutdown(), clear EXT_CH_EN and remaining enable
>   bits on partial errors in s2mpg10_meter_stop(), retry buffered restart
>   on transient PM errors, and handle DSM trim restore/re-init across
>   hibernation (Sashiko).
> - iio: adc: s2mpg10-meter: add a platform_device_id table so the driver
>   can still bind and expose internal rails and VBAT when a DTB omits
>   the optional power-monitor subnode (Sashiko).
> - Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6=
b77caf@linaro.org
>=20
> ---
> Andr=C3=A9 Draszik (18):
>       dt-bindings: iio: adc: add samsung,s2mpg10-meter
>       dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
>       dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
>       mfd: sec: Add compatibles to s2mpg1x meter cells
>       iio: ABI: add power, current, voltage and energy attributes
>       iio: adc: add Samsung S2MPG10 power meter driver
>       iio: adc: s2mpg10-meter: add external shunt channels
>       iio: adc: s2mpg10-meter: apply DSM offset trim workaround
>       iio: adc: s2mpg10-meter: add sampling frequency control
>       iio: adc: s2mpg10-meter: add triggered buffer support
>       iio: adc: s2mpg10-meter: add accumulated energy channels
>       iio: adc: s2mpg10-meter: add suspend and resume support
>       iio: adc: s2mpg10-meter: add chip info structure
>       iio: adc: s2mpg10-meter: add S2MPG11 support
>       arm64: dts: exynos: gs101-pixel-common: add power meters
>       arm64: dts: exynos: gs101-pixel-common: add s2mpg10 power hwmon
>       arm64: dts: exynos: gs101-oriole: add power meter and hwmon
>       arm64: dts: exynos: gs101-raven: add power meter and hwmon
>=20
>  Documentation/ABI/testing/sysfs-bus-iio            |   17 +
>  .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    |  124 ++
>  .../bindings/mfd/samsung,s2mpg10-pmic.yaml         |   29 +
>  .../bindings/mfd/samsung,s2mpg11-pmic.yaml         |   29 +
>  MAINTAINERS                                        |    3 +
>  arch/arm64/boot/dts/exynos/google/gs101-oriole.dts |   51 +
>  .../boot/dts/exynos/google/gs101-pixel-common.dtsi |  342 ++++
>  arch/arm64/boot/dts/exynos/google/gs101-raven.dts  |   38 +
>  drivers/iio/adc/Kconfig                            |   13 +
>  drivers/iio/adc/Makefile                           |    1 +
>  drivers/iio/adc/s2mpg10-meter.c                    | 1940 ++++++++++++++=
++++++
>  drivers/mfd/sec-common.c                           |    4 +-
>  .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |   74 +
>  13 files changed, 2663 insertions(+), 2 deletions(-)
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261203-s2mpg1x-odpm-232022609a05
>=20
> Best regards,
> -- =20
> Andr=C3=A9 Draszik <andre.draszik@linaro.org>
>=20

