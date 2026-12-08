Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718315;
	b=KrZ8CpZMR7OVm21wrML/yRFPzJRy+U2B2E9ygkvdOap5Et0lHm3trlokdPz4iDRwt3IS
	 OPzQ1WV3BA2k64USAQrOKl5L/FJKemOZZuxGsDnwwgY2m9B0OypETubHEOpEUDEVG6vSF
	 qceQwT1NXLDIuq+0UmC2EU/lxn8QnqkleJu/Gq1Hy31BXKtCyQdRJ4XhZ1DafcltTIkqK
	 7/MobAXk4O7AuZHM/jzS/WHGaIGm5f7yNQ+9R9q53B1sa0YNHZDSFDf1ohH7d9DAZLneT
	 M5PZHwG2FtJ3O/17YpZe5E2qXFeLxMy9yas8AB66PD1pQG8y5E6EfR/mmYlNVRlo8OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718315;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=4Cna1RHGA1vc5JW97cqUH12X6+vp/KXfuxFFWZHc5Bk=;
	b=veBRTnhoFMS4JTndt0ltJlPUJxDarAMlAva5fmt5UKZcPRs+s8tpt//o62rzYZg8s0QS
	 rD+x7cBBKKDKa+g3xcbxqFkp02WIV8CuT0A5SUs6+JKHFD9EAPcO1rkkqt+EONStYBbJq
	 CIJRrLgktYHzx/SZWM3Pc4zwGU24z5I2mf0CowL4cEzeLWR4lcSfYxRDPSSlnP5dRMPLw
	 uAcs/CKdRAiB/7GmHyim+Qn8s9SKKGfln3kBEpkGWKGxohL5iQm4J1uJghbNBcQrShaQe
	 xo8MI9HC22mpNFR2kRFd34hHgQZy0Pzvvovz6bb23nPp4QGCIz3f0PB7St+PGXOTJDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gU9LClaS;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962EF606A334;
	Tue,  8 Dec 2026 08:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962EF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gU9LClaS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796718315; x=1828254315;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dcrDL5jToVbIUJVXNhBAN+3lVVlxuLA9FTnJB2L+JsI=;
  b=gU9LClaSuqBNqv5QG1fIUwD2MuaJ8iEGTzb0E6wtz/SaxGQTL8khzt7X
   UCdVj+zda59xwtPUmqg9NTptOFpxrxEv2c7qm3cZN1tv+iEqjTzEXsuAd
   Fq2RQ6DD3jcjZxNjD2upVpDA56DHjZmaQpJem/q6YBjTdE5BS6xOcw8vW
   B9sIfAqUI8tIPUrpxmSo+ZduqqyEz9R7GpvA05t7LwPdrszxEZBcxdD8e
   GV6UqYcW3gUQSZlpBz1v4bXxMQUFaz92H3Z7FM5W4QKgc02vlbV2OROmX
   1SqdQVTM/W69j0bUd7+mb+a5f8kuF3+40E0zqiLmIZUf0n4L8AexQ8rcU
   A==;
X-CSE-ConnectionGUID: HTZ0zfFbS72dOG9VrcKQEw==
X-CSE-MsgGUID: QnA3PQYfT0GlKjVSeTUwSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="233769"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="233769"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:25:14 -0800
X-CSE-ConnectionGUID: WbvKs7IAQa6aHfvwdgm46A==
X-CSE-MsgGUID: 1Q8T5mi5S2eNZ87m6C/1DA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14858960"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:25:09 -0800
Date: Tue, 8 Dec 2026 10:25:07 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: rodrigo.alencar@analog.com
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 00/11] iio: frequency: add support for the ADMV1355
 upconverter
Message-ID: <axe-4wL5EUjIg81y@ashevche-desk.local>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 08:07:12PM -0600, Rodrigo Alencar via B4 Relay wrote:
> The ADMV1355 is a 17.7 GHz to 55 GHz wideband microwave upconverter,
> with baseband I/Q, complex IF and IF hybrid mixer inputs, an LO chain
> with tunable filters and I/Q phase/offset trims, low and high band RF
> chains with filters and attenuators, a temperature sensor, and two
> lookup tables (LUTs) for fast switching of its settings.

Why a brand new driver?

> The channels follow the signal chain: the RF output (out_altvoltage0),
> the LO input (in_altvoltage0) with I/Q children for the phase trims and
> nulling offsets, the temperature sensor (in_temp0), and the complex IF
> input (in_altvoltage1) with I/Q children for the IF attenuators. The
> input is selected by the adi,input-mode property, and the IF channels
> are left out with the baseband input. Existing ABI is used where it
> fits: hardwaregain for the attenuators, calibphase and calibbias for
> the LO trims, and filter_type, extended with "narrowband", for the LO
> filters.
> 
> What is left custom, documented in generic terms in
> sysfs-bus-iio-frequency-admv1355:
> 
> - band (low/high), on the RF output and the complex IF input: the
>   chains overlap in frequency, so the selection cannot be derived from
>   a frequency attribute.
> - sideband (lower/upper), on the LO input: it depends on the IF
>   frequency plan, unknown to the driver.
> - calibbias_calibration, on the LO input: runs the automatic LO
>   nulling. The temperature sensor shares its ADC, so the nulling runs
>   again after a temperature read.
> - filter_low_pass_raw and filter_high_pass_raw, on the RF output: the
>   datasheet gives no cutoff frequencies for the RF filters.
> - filter_preset and hardwaregain_preset, for the LUT entries.
> 
> The LUT contents and configuration are loaded through the firmware
> upload framework, as iio:deviceX:filter_lut and
> iio:deviceX:hardwaregain_lut. Each LUT entry is a preset: writing
> filter_preset (0 to 63) or hardwaregain_preset (0 to 66) applies it and
> enables the LUT, and writing -1 disables it. While a LUT is enabled,
> the settings it controls read back the applied values, and writing them
> returns -EBUSY, except for the RF filters, whose bypass overrides the
> LUT until the next filter preset.
> 
> The LO input clock is optional, as the LO source is not always a clock
> provider. Without it, userspace writes the LO frequency, used to set the
> LO filters. On 32-bit platforms, the LO rate does not fit an unsigned
> long clock rate, so the LO frequency has to be written there.
> 
> Documentation/iio/admv1355.rst describes all the attributes and the LUT
> blob format. Feedback on the ABI is welcome, as I am not entirely happy
> with it!

-- 
With Best Regards,
Andy Shevchenko


