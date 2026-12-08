Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750366;
	b=jOTxpgfZZPK7mQpjtjiKrMiKvcGb5xUo3TCVc2C/WA3ZJQnk6VKGDwMS/yiHBtAoo84s
	 rrGdYb3Gf6KeSvSFtWpJXk8XhkvLvZBjEef5BBYu+yWI77VDFaFx3IdSKIhuzaXC/WtVk
	 7d7P/7wK4j8jcLzSalMHj15JpH3nktp9FDGkF8CUmuDcFhyOhUhl2+JnF0fupJkv9eRCD
	 KRhosfs/R3UnPySQMP7fpTwLX8EOHEmyKSogrHcKmKCxGZUIHuMlaYGvIkXHhRJbzN61l
	 TgXL1FwL52PCDlQnlZ4sFGfI3a9YM0tHKxgFbjHc0asFKTsTx2rSmpfOizvz64DwDFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750366;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9q1QU2iW7qMTVmkaPw9Cc9xMcvHcTu3fnoe082Xabcg=;
	b=fU6HnZ1AWZyh36YsFiygRnoKbvGbzAO5wmR33T8DRZPxI1x/J3XzrcQRc+6bgWCBDOk0
	 JWCTzfUfrqCFID4nhwcj03BEVgXvnmdGguG5IpFbjKtHruAd529G3zAMIjbtEA1GrKtHB
	 hTLohcNiSZb43iJo4ojPOjORIYFzk+uxczR0gG+/cz6svZR/ZbCTgz5XdsaxvcOGHnDUi
	 X3wfhUb3BU1rGj1hz4E2kG7A1Gu7LMROdSCXgedurLhGhSfNrrhKQpgq4gUyrdyrwKF0Q
	 8fT/P5/UVwI5LHClHx6wzpZg74nVtb+V8SVun97gw0CExWSy1A+NKNPyHNGkLNFompQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDevH7w3;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E34606A31D;
	Tue,  8 Dec 2026 17:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDevH7w3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796750366; x=1828286366;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9q1QU2iW7qMTVmkaPw9Cc9xMcvHcTu3fnoe082Xabcg=;
  b=UDevH7w3lRms5eUwaf3Exfx+QVnr6s9wFkHMmo0n+ufpj0ZTNRnsiI83
   SbrbeN44lVr+bMJpdIcalnjm750eyTI+3mMyWNBBE7cF66XdntAtGrKmm
   tWeXKQuuixeiLsRWFwSNVEImr5ZREQPu0bbrs2M2+Ld0OmRpXdR+CkmdW
   jViIwE8Z1y+0t8lPuKHFffHTgCvPK7Xg6NlDhfQDzJjPAQyEGbiVo5JLc
   HKCQNpEOXFh0qG8EN4o4TtsTcDyDxXZXwtZznPifQzzt/qZt7M8S/tHN3
   ivlLxb2eZR7xd60WZtX2HAnasoClO2N7Z9F8cTBJpHsL5ms9XTyNRarrf
   Q==;
X-CSE-ConnectionGUID: RsvQSp/sTiGWEHAnO0TgBQ==
X-CSE-MsgGUID: XjVyS/KSRs6seajfI585Lg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5746982"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5746982"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:19:25 -0800
X-CSE-ConnectionGUID: wMxlipFaTjK1q2bUGsr7Bw==
X-CSE-MsgGUID: 6M2FtHYWQxaGzGOnatzmpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6534028"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:19:21 -0800
Date: Tue, 8 Dec 2026 19:19:18 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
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
Message-ID: <axg8FrNw-wU2Z9Dp@ashevche-desk.local>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <axe-4wL5EUjIg81y@ashevche-desk.local>
 <nt3vmbqlwm7hp6ojhxnvpl7nycdn7obdyqbbosfcqweynfdxqb@mt3yckprtt4j>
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
In-Reply-To: <nt3vmbqlwm7hp6ojhxnvpl7nycdn7obdyqbbosfcqweynfdxqb@mt3yckprtt4j>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 11:12:28AM -0600, Rodrigo Alencar wrote:
> On 08/12/26 10:25, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 08:07:12PM -0600, Rodrigo Alencar via B4 Relay wrote:
> > > The ADMV1355 is a 17.7 GHz to 55 GHz wideband microwave upconverter,
> > > with baseband I/Q, complex IF and IF hybrid mixer inputs, an LO chain
> > > with tunable filters and I/Q phase/offset trims, low and high band RF
> > > chains with filters and attenuators, a temperature sensor, and two
> > > lookup tables (LUTs) for fast switching of its settings.
> > 
> > Why a brand new driver?
> 
> I assume that you refer to the existing ADMV1013 driver. They don't really share
> anything in common (except that they are microwave upconverters).
> - SPI interface: the ADMV1013 uses 24-bit frames with a 6-bit address and 16-bit data.
> The ADMV1355 uses the standard ADI SPI interface: 16-bit addresses, 8-bit registers.
> - Register map: the ADMV1013 has about 10 registers. The ADMV1355 has a different map,
> with NVM, LUTs, an ADC and temperature sensor, automatic LO nulling, dual RF chains,
> RF filters.

Thanks, please keep this summary in the cover letter next versions.

> > > The channels follow the signal chain: the RF output (out_altvoltage0),
> > > the LO input (in_altvoltage0) with I/Q children for the phase trims and
> > > nulling offsets, the temperature sensor (in_temp0), and the complex IF
> > > input (in_altvoltage1) with I/Q children for the IF attenuators. The
> > > input is selected by the adi,input-mode property, and the IF channels
> > > are left out with the baseband input. Existing ABI is used where it
> > > fits: hardwaregain for the attenuators, calibphase and calibbias for
> > > the LO trims, and filter_type, extended with "narrowband", for the LO
> > > filters.
> > > 
> > > What is left custom, documented in generic terms in
> > > sysfs-bus-iio-frequency-admv1355:
> > > 
> > > - band (low/high), on the RF output and the complex IF input: the
> > >   chains overlap in frequency, so the selection cannot be derived from
> > >   a frequency attribute.
> > > - sideband (lower/upper), on the LO input: it depends on the IF
> > >   frequency plan, unknown to the driver.
> > > - calibbias_calibration, on the LO input: runs the automatic LO
> > >   nulling. The temperature sensor shares its ADC, so the nulling runs
> > >   again after a temperature read.
> > > - filter_low_pass_raw and filter_high_pass_raw, on the RF output: the
> > >   datasheet gives no cutoff frequencies for the RF filters.
> > > - filter_preset and hardwaregain_preset, for the LUT entries.
> > > 
> > > The LUT contents and configuration are loaded through the firmware
> > > upload framework, as iio:deviceX:filter_lut and
> > > iio:deviceX:hardwaregain_lut. Each LUT entry is a preset: writing
> > > filter_preset (0 to 63) or hardwaregain_preset (0 to 66) applies it and
> > > enables the LUT, and writing -1 disables it. While a LUT is enabled,
> > > the settings it controls read back the applied values, and writing them
> > > returns -EBUSY, except for the RF filters, whose bypass overrides the
> > > LUT until the next filter preset.
> > > 
> > > The LO input clock is optional, as the LO source is not always a clock
> > > provider. Without it, userspace writes the LO frequency, used to set the
> > > LO filters. On 32-bit platforms, the LO rate does not fit an unsigned
> > > long clock rate, so the LO frequency has to be written there.
> > > 
> > > Documentation/iio/admv1355.rst describes all the attributes and the LUT
> > > blob format. Feedback on the ABI is welcome, as I am not entirely happy
> > > with it!

-- 
With Best Regards,
Andy Shevchenko


