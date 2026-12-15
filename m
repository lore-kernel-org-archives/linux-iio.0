Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378230;
	b=FCXJi3+ntnz37R+jcZd45rlXdLXf0bIeiTfHtS3xA/Krq4up5Rr2P2Ppy291Mg0LXlj5
	 gUJc4PIEPtAq/qzVm1qj1G/iOWc/XeX/9BM4McLaVCHvYgyYg/6ps0/9o5e119hXBaMzB
	 /3u61n+88hKxm5csbRyJp81fvm57l9fGeE11eGUc8Ag2o0dY37AUFWGBGDEeNX29nNot7
	 Fj3vHh3/5RHFH9jGtZ0BDahKQ1/Fxix1MbdW0pfsAS+F2/n90kYc/0HJVrMUECYYaaN53
	 8XeIKHW3hKIcL1PONqk7Ja4NAhrWTwJoB834tgh2K6HtHL8//ww1Amhuvxdt6o97pOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378230;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=xKGSqiXWt5ysq+PDqKN3OzV258tjwgyF42OfO9pWrEc=;
	b=KpeSCZDZCX38jAc878pqLoEPe3XaQr8xTmOfcRecfsnnZmJ5kSknQgr1KimBbF3yUznI
	 vLsInXle/UrUzDSa2D0YHiMbZcDz2eQ3PBPmh5YMw6hgGazu+Q1Z+K6k8OvqjEtW98uPr
	 F/1s/KVY2TE6fcl1cnqn6okcDIQW/vx1VV9nmfOHXpHeIAOOg/M6OVk2pjp2jejnRExz0
	 d5IKfKTnjrhJddbFayCNlpZxicxOYpPMcJuIPRayAZcgdbCwWNtAVwFI9Vb57x2rp6Qq3
	 BB1Qvo34OOpNIj8wKZIPZabIlgVPWFGdcqTqX9zM/uxGxR7RnvFHDT2jjf3xhxrQoFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h7BbSlyj;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5C4606A321;
	Tue, 15 Dec 2026 23:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5C4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h7BbSlyj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797378228; x=1828914228;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=xKGSqiXWt5ysq+PDqKN3OzV258tjwgyF42OfO9pWrEc=;
  b=h7BbSlyjLrljQzsaZVPnjhLH/e1CKR8IQc1ZQvhVok390VE73UNkJw6V
   V4v+MtPblErK4gl9PkCYDWAZkcX9AzrzX0W+Bxfz8FbK9+F34xAbZutAN
   q0tDlOVaawk8wzdrbZlh+5dWr5Ut50HBrpZvLdonnVAK/GH4I+A9li4S6
   ExbF+xvMqzKU891I5x8d4BzQsnQwXARix3iFTeQrmTiuupe2GKkWQP0Ip
   N90eys6EiulYRmb5KHKc2h1bbTJTRYuZAdBdh5DIGeQEnGiZWqdQCFJRu
   nUOBmu4C3tR8uUEcrP78gpSG5n6edowjZJfaew7P+rIgSQPBnGU+GQ+LL
   Q==;
X-CSE-ConnectionGUID: 238ZvonvQ2mqJ1+zro1ruA==
X-CSE-MsgGUID: CQkbb2RYSEiuJiKWnZw4UA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6475734"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6475734"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:43:47 -0800
X-CSE-ConnectionGUID: yNyxY4UIQZeOScKto7T2eQ==
X-CSE-MsgGUID: McI60CCFTG+Qnki1xy/Uig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17088354"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:43:43 -0800
Date: Wed, 16 Dec 2026 01:43:40 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Message-ID: <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 03:44:17PM +0000, André Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> measures up to eight inputs at a time using a multiplexed 12-bit ADC.
> Inputs are the outputs of the PMIC's buck converters and LDOs, and three
> external rails per PMIC that are sensed across shunt resistors. For each
> slot the PMIC provides the latest current or power sample, and it
> accumulates the power samples.
> 
> Add an IIO driver for the power meter that exposes channels for all
> regulator outputs and for the external rails described in DT:
>   * in_powerY_raw and in_currentY_raw perform a single-shot measurement
>     using slot 0; the meter stays stopped while idle.
>   * in_voltageY_raw reads the voltage on the VSEN_P pin of each
>     external rail described in DT, numbered like that rail, and the
>     battery voltage (in_voltage0_raw). The datasheet gives the VSENP
>     LSB as 5.4 V / 4095 and no VBAT LSB; VBAT uses the same LSB.
>   * Buffered capture supports up to eight inputs selected through the
>     scan elements, with power and current of the same rail mutually
>     exclusive because one slot reports only one of the two.
>   * Energy is exposed only as a scan element, accumulated from the time
>     the buffer is enabled. A delayed work latches the accumulators
>     before the 20-bit sample counter overflows. The sample period for
>     the energy is measured from the sample counter and the time between
>     accumulator snapshots, because the PMIC sample clock can be several
>     percent off nominal: between -5.9 % and +7.7 % on the six PMICs of
>     two oriole and one raven.
>   * A triggered buffer is used because the PMIC has no data-ready
>     interrupt. Buffered timestamps are captured after acquiring the lock
>     and checking that the meter is running, right before the ASYNC_RD
>     latch and bus reads, so they align with the accumulator latch
>     without fsleep or bus-read jitter. A top half such as
>     iio_pollfunc_store_time() is not used for them, because it does not
>     run when a trigger is polled with iio_trigger_poll_nested().
>   * sampling_frequency sets the internal ADC rate for all inputs, and
>     in_currentY_sampling_frequency sets the delta-sigma rate for the
>     external rails. Writes are only allowed while not buffering.
> 
> The datasheets give the bus-voltage resolution as 5.4 V / 4095 and the
> maximum measurable shunt voltage as at least 30 mV, but do not print the
> shunt or external power LSB. Measurements on Pixel 6 (oriole) confirmed
> the 3-bit right shift between the I*V product and the 21-bit power
> register against the battery voltage. For the shunt LSB, the driver uses
> 32.5 mV / 4095 (0.7936508 mA per LSB with a 10 mΩ shunt), about 0.01 %
> above the downstream driver's 0.7935698 mA. On-device measurements
> favour a full scale of at least 32.5 mV: computed with a 30 mV full
> scale, display load steps on the display rail were 0.897 (95 %
> confidence interval 0.866 to 0.930) of the steps measured by the battery
> fuel gauge on oriole, with all three EXT_CH_EN bits set, and 0.875
> (0.848 to 0.904) on Pixel 6 Pro (raven), with two bits set, against
> 0.923 expected for a 32.5 mV full scale. All other PMIC rails together
> changed by less than 0.3 % (oriole) and by 1 to 2 % (raven) of the
> display step. The fuel gauge's accuracy and the shunt tolerance are not
> known.
> 
> The external inputs are not accurate at small currents. The S2MPG10
> datasheet specifies an input-referred shunt offset voltage of up to
> 100 µV RMS (about 13 LSB) and a shunt gain error of up to 3 %, and
> marks these values as based on simulation. With a 10 mΩ shunt, the
> offset alone corresponds to 10 mA.
> 
> On S2MPG10, the factory delta-sigma modulator (DSM) offset trim split
> across S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and
> S2MPG10_METER_BUCK_METER_TRIM3[7:6] sits too low, clipping low external
> shunt currents to zero (measured as -26 at boot on oriole, where each
> step shifts S2MPG10 external shunt current by about 1 LSB while leaving
> voltages and internal rails unchanged). Following the downstream driver,
> add 28 (saturated at 127) to the 8-bit signed trim on probe, and restore
> the original value on unbind and shutdown so rebinding or kexec does not
> apply the shift twice.
> 
> With a single EXT_CH_EN bit set, an external rail reads differently than
> with all three bits set. On oriole and raven, display load steps with a
> single bit set read 0.87 to 0.88 of those with all three bits set, and
> black-screen readings were 285 to 475 mW higher. Against the battery
> fuel gauge, the steps read 3 to 4 % low with all three bits set. With a
> single bit set, three load cycles on raven read between 12 and 25 % low,
> 18 % on average. The driver therefore enables all three external
> channels whenever it measures an external rail. This does not hide the
> other rails: on oriole, a load step of about 5 mA on the WLAN/BT rail
> read 0.90 as much with only that rail's bit set as with all three bits
> set.
> 
> After an increase of the internal sampling rate, the meter reads zero
> for a while, regardless of the previous rate (seen on 7.8125 -> 1000,
> 500 -> 1000 and 125 -> 250 Hz). On 500 -> 1000 Hz, waits of 130 ms and
> 132 ms after setting METER_EN still gave zeros, while waits of 134 ms to
> 146 ms gave none. Writing INT_SAMP_RATE before setting METER_EN does not
> avoid this. The driver therefore waits 2 sample periods after starting
> the meter, plus 140 ms after a rate increase. When an external rail is
> measured, it waits at least 150 ms plus 6 periods of the external
> sampling rate, which covers startup of the external rails and rate
> increases from 7.628125 to 122.05 Hz.
> 
> The power meter is stopped during system suspend if a buffer is active,
> because the driver can not latch the accumulators then, and on system
> shutdown. Energy consumed while suspended is not counted.

Nice, but please, split this most likely AI generated code to a few phases.
Start with bare minimum to support one type of the device (I see there are at
least two supported) and add feature-by-feature in a form of a patch series.

1700 lines is hard to review from scratch.

Also make a commit message readable, and not a Dostoevsky novel.

...

> +#include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
> +#include <linux/align.h>
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/bits.h>
> +#include <linux/build_bug.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/device-id/of.h>
> +#include <linux/devm-helpers.h>
> +#include <linux/iio/buffer.h>
> +#include <linux/iio/iio.h>
> +#include <linux/iio/trigger_consumer.h>
> +#include <linux/iio/triggered_buffer.h>
> +#include <linux/iio/types.h>
> +#include <linux/interrupt.h>
> +#include <linux/jiffies.h>
> +#include <linux/limits.h>
> +#include <linux/lockdep.h>
> +#include <linux/math64.h>
> +#include <linux/mfd/samsung/s2mpg10.h>
> +#include <linux/mfd/samsung/s2mpg11.h>
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/string.h>
> +#include <linux/time64.h>
> +#include <linux/timekeeping.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/units.h>
> +#include <linux/workqueue.h>

It's way too much. Read the mailing list archives of linux-iio@ to find the
usual comments given against AI-generated contributions.

...

While deleting the code for this email to be shorter I briefly looked at it and
it is not so bad, but due to length it's hard to review.

-- 
With Best Regards,
Andy Shevchenko


