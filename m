Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120669;
	b=2viXQhiquutak2p9QqMypaBgxw3xDSJdI3DOudES+tgsqayJXB+Ko7turOBWU2YeQ0Jl
	 pUqBFcMWdsd9Wm5vKuf3RtN3S/lk+sk8AouHvxfxrlMnyK/ZyUyo/nJLW53wquQGmf5RW
	 /CNEARH79gVVTCg7Ejmyxqvn0qzPOHvgkW+1tVE+4o80tf1SmExvR4ejD4XvEr3zG7e31
	 luWn1fn1T0FjrVDCLbPJablf38BCy4pR2YpO80GUGglPLIKKJY9shXczI+obIV2XlPYFZ
	 RJvga4qSx1wC80sZ96CyyWPG5jzRbo/EVlFnAeLGfsRimP+T9qvdxaCAFTa2e8+qlwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=uca+PrNhZzyeRM0+xp9X4ntBlnUwQ4RaOocC2ExFtKg=;
	b=wXwYqpaktf+++b1leoEEY2yYmkHSAAWv2wFShuDSmeSs3jG8QE5hMK7qm3zBSqFCTRMZ
	 U29tkWEFfhsSYnTJZodYhrIEU3OFalXvIQH+B61cGHldmPhvkEROa0ZtU2iAwTzRfvc4H
	 xcaGxTFEoyrIk1DzvXe65lNPIfGPUCmNcGVlFyGg/jElDlVVSDk5YGve/WFPLapNENpUj
	 e/KuJ4D42pLELcTeO/04VW5QoiNNoXa7Et9TO+p6gHDXEWxciSXSfoXPtsJb3RDCAINMA
	 JC7bnWjk5X+U9Gq4uU067EaL3Tfv0h1oyBGRnLALRLgxXoEdoo3TH15ccRjhNEYefAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0QO+xSz;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFF4606A68A
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 10:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DFF4606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0QO+xSz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796120669; x=1827656669;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uca+PrNhZzyeRM0+xp9X4ntBlnUwQ4RaOocC2ExFtKg=;
  b=N0QO+xSzOVCkbEB8ORgAjZaI2WuyyLgxwqeVCzXnBJZZkzuc9EZLnRas
   bSUXfvaRfk8n0aJ2twEvajRcwjJVeqvMyIlU7KlVpi099E6gp/a5lee2a
   jRlr1VkBkdQQmK8ko227N12ULbSCCC9ROgk+OWMC7IHd7mFqP1iC1yMIe
   +q/cgpY0b1kpmUZHy+nqWjkXt0G6UNbZBMmZnAeMSsl4YVzzczoybPITJ
   Ky/MMAmGsOYyL7darRl/LPpFmWwg93//IBczYiojkg0Jvc0gPAT2N0fik
   g+YcEGbSf8kTT3RwWNA/MJoJ+W3W4cDza3DpEucY0lVu+AOmLA13Aihi9
   Q==;
X-CSE-ConnectionGUID: Ivxt+GT6RI+lAyBJPAGdxg==
X-CSE-MsgGUID: wPnXvD+VQSKSznfrMtGUqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4882678"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4882678"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:24:29 -0800
X-CSE-ConnectionGUID: TcDScQSATym9haxaqGFFHA==
X-CSE-MsgGUID: p8Q2C1M8R4SIGAbcwwYx1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13182338"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:24:25 -0800
Date: Tue, 1 Dec 2026 12:24:23 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: hexin@hexin.host
Cc: linux-iio@vger.kernel.org,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com
Subject: Re: [PATCH v2 01/18] iio: accel: stk8ba50: support mount matrix
Message-ID: <aw6gV2xI2vXbKYcX@ashevche-desk.local>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
 <20261130-work-v2-1-9eccecc71702@hexin.host>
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
In-Reply-To: <20261130-work-v2-1-9eccecc71702@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 02:29:30PM +0800, He Xin via B4 Relay wrote:
> 
> The driver ignores the mount matrix described by the firmware (ACPI _DSD
> "mount-matrix" or the devicetree property), so the orientation reported to
> userspace is wrong whenever the sensor is not mounted axis-aligned with
> the display.

Why is this used on ACPI platform to begin with?!
ACPI has its own established method(s) (okay, de facto), which we use across
the drivers. It's called ROTM IIRC.

> Read the mount matrix at probe time and expose it through
> IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.
> 
> Tested on a tablet whose sensor is mounted rotated 180 degrees about X:
> without the patch in_accel_mount_matrix is absent, so iio-sensor-proxy has
> to fall back to a udev/hwdb override; with it the matrix from _DSD is
> reported and the orientation comes out correct.


-- 
With Best Regards,
Andy Shevchenko


