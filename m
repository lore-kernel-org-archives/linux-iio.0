Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570430;
	b=uvXqDwq9Kl6rRXLarqO5EGznHG5xaqSazWC72FOrXcQZ9JvoKCOrQAY13CNSR6yeWCuK
	 C/+YldiePDQxKMm743B5H9TuEz3aaP8imGu5TehH5EjE9kx0IKtnxq5mUgaQzWNDBTxoA
	 wdIYmwHhzoY89Ef439s2SglsCm27KBDMg1xbVjHBhI/rF9ortmtegYfjY6peLUZvQg4pp
	 eQ6ISVUnhbrb4SxaWAxA4wR6kYniuFRpS2qKsGp0WZwjSXsiXh7pqP2XLtDPYV4+95m8N
	 9Z3JPcFgvjb+Hs8D0hYrjaG4VWrlqURsCAuskWWvofIt2EKGSlpUSlXfliLc9n2pX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570430;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FjzxuG/5/+hYbsTbQ1laJc9XilRk+RQYnlEGEZ5QEuI=;
	b=rXNlsmbDURK4LhF/TzEZCX+THEFpKqtc/ziCLRzRHOgWU3U0hFpfQof8ipH1YziFFCb2
	 goWMkcpADsSu/wfsiaqD+Yf7aNATPl4NZzjoC4EwofVCQyylh8g5YjO1X+3RBiRB3gGTi
	 eBL5bk5VJiU2enfbMFvjZqTb/SsGSO8055SL/EJY2SzfGTfXitJxTiKLpXg9lWcvelxOi
	 LBW9bUt5ljp2CFBAq6UQxhRFQnvSjHlNUHm93TRimP/bMCMrsPpxJ+bMuf9ClDNUdKuVU
	 vit/umhklL8zCKu5LQpEHZ/xNQNuvaAySlIDmeVqABcgoP86covSsYAv8C5ERgDu6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx+IkDXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18391606A31F;
	Tue, 29 Dec 2026 18:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx+IkDXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9841F000D9;
	Tue, 29 Dec 2026 18:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570429;
	bh=FjzxuG/5/+hYbsTbQ1laJc9XilRk+RQYnlEGEZ5QEuI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Wx+IkDXuh7qsQJJp4b42M5+Iy7bh4GYyzjZwU1TkU19I2poiMkuz5TwNIoqNQ+IQy
	 aHGGUMeh5dcI+vbTo+7IIqSRZ1wSARlvSL57UUzpMyhGsESEectN3o3qNxL8zDRGFe
	 6l5SY/C5dmXBsQ1K/QD8/ASuWsWGTpntvfFpN4mhxvKlg8CTDQ8cOlkWbMyyPHTLKQ
	 a2mVQVuYPr4kAdPRcapow7FrB1Nkkvk3ylKl248DqQ9RimvooH2s6NZocvdj8ZWx/A
	 0YxjM4UGPn3BxmN3q1swOb9+HsznbD1pezRfWLGf9lm9O26LOG7cdYSsmvs2RHtb3T
	 a3wRVVrwGXhDQ==
Date: Tue, 29 Dec 2026 18:53:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v2 10/11] iio: ABI: add docs for admv1355 sysfs entries
Message-ID: <20261229185338.547cb151@jic23-hlaptop>
In-Reply-To: <20261221-admv1355-driver-v2-10-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
	<20261221-admv1355-driver-v2-10-c8e081967204@analog.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 10:16:05 +0000
Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:

> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> 
> Document the device-specific sysfs attributes of the ADMV1355 driver:
> 
> - band selection for channels served by per-band signal chains.
> - mixer sideband selection for the LO channel.
> - unscaled I/Q phase calibration.
> - calibbias_calibration, to run the automatic offset calibration of a
>   channel, such as the LO leakage nulling.
> - filter_preset and hardwaregain_preset, to select the predefined
>   settings, such as the LUT entries, applied by the device.
> - filter_low_pass_raw and filter_high_pass_raw, the unscaled settings
>   of filters whose cutoff frequency is not characterized for each
>   setting.
> 
> Extend the generic filter_type ABI to altvoltage channels, add the
> "narrowband" value, and describe "wideband" for tunable filters, as
> used by the LO harmonic-reject filters.
> 
> Also document the standard attributes of altvoltage channels that the
> driver creates: add them to the generic hardwaregain, label and
> calibbias_available entries, and add an entry for the frequency of
> altvoltage inputs.
> 
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>

> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-frequency-admv1355 b/Documentation/ABI/testing/sysfs-bus-iio-frequency-admv1355
> new file mode 100644
> index 000000000000..9ea7bc484127
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-bus-iio-frequency-admv1355
> @@ -0,0 +1,105 @@
> +What:		/sys/bus/iio/devices/iio:deviceX/in_altvoltageY_band
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_band
> +KernelVersion:	7.5
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Select the frequency band of the channel, when the channel is
> +		served by separate signal chains, each covering a frequency
> +		band. Valid values are listed in the corresponding
> +		_band_available attribute.
> +
> +What:		/sys/bus/iio/devices/iio:deviceX/in_altvoltageY_band_available
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_band_available
> +KernelVersion:	7.5
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		List of frequency bands supported by the channel, for example
> +		"low" and "high".

I'm never keen on things as vague as low and high. Why can't we give a numeric value
of some type?

> +

> +What:		/sys/bus/iio/devices/iio:deviceX/in_altvoltageY_calibbias_calibration
> +KernelVersion:	7.5
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Write 1 to run the automatic offset calibration of the channel,
> +		for example LO leakage nulling of a local oscillator (LO)
> +		channel. The offsets found by the calibration are applied by
> +		the device, and may not be reflected in the calibbias
> +		attributes of the channel components. Writing one of those
> +		attributes afterwards replaces all the calibrated offsets of
> +		the channel with the values of those attributes. Returns
> +		-EOPNOTSUPP if the calibration is not supported by the device
> +		configuration.

Do we need a control for this? Sort of sounds like it could be run on driver probe.

> +
> +What:		/sys/bus/iio/devices/iio:deviceX/filter_preset
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_hardwaregain_preset
> +KernelVersion:	7.5
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Index of the predefined filter settings, or hardwaregain, preset
> +		applied by the device, such as an entry of a device lookup table
> +		(LUT). Writing a non-negative index applies that preset, and
> +		writing a negative value stops applying presets, reading back
> +		as -1. Writing an index returns -ENODATA while the presets are
> +		not loaded. If the presets are selected by hardware, such as
> +		input pins or a sequencer, writing a non-negative index enables
> +		them, along with any part of the selection that the hardware
> +		does not make, such as a LUT page, and reading returns the
> +		preset currently applied. While a preset is applied, reading
> +		the attributes of the settings it controls returns the applied
> +		values, or -EBUSY if a value cannot be represented by the
> +		attribute, and writing them returns -EBUSY, unless the device
> +		can override the preset for that setting: the written value
> +		then applies until a preset is written again.

I'm a little confused why we need the sw select version of this. Is that to kick
off the state machine from a particular preset choice?

> +
> +What:		/sys/bus/iio/devices/iio:deviceX/filter_preset_available
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_hardwaregain_preset_available
> +KernelVersion:	7.5
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Range of valid presets, given as [min step max], where -1
> +		stands for no preset.
> +
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_filter_low_pass_raw
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_filter_high_pass_raw
> +KernelVersion:	7.5
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Unscaled setting of a controllable low pass or high pass
> +		filter applied to the channel, for filters whose cutoff
> +		frequency is not characterized for each setting, so that
> +		filter_low_pass_3db_frequency or filter_high_pass_3db_frequency
> +		cannot be provided. How the setting relates to the cutoff
> +		frequency is device specific. The valid settings are given by
> +		the corresponding _available attribute.

when you say device specific. What device? If it's this one I don't understand why
we don't know more about it.

> +
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_filter_low_pass_raw_available
> +What:		/sys/bus/iio/devices/iio:deviceX/out_altvoltageY_filter_high_pass_raw_available
> +KernelVersion:	7.5
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Range of valid unscaled filter settings, given as
> +		[min step max].
> diff --git a/MAINTAINERS b/MAINTAINERS
> index aa81bd248658..47ac77ddc649 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1897,6 +1897,7 @@ ANALOG DEVICES INC ADMV1355 DRIVER
>  M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
>  S:	Supported
>  W:	https://ez.analog.com/linux-software-drivers
> +F:	Documentation/ABI/testing/sysfs-bus-iio-frequency-admv1355
>  F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
>  F:	drivers/iio/frequency/admv1355.c
>  
> 

