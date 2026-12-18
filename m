Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636806;
	b=SO+OWlae/k1HY4I3kW8fag2VNpA7CRrtU98fcqChFuw5aN38GlBOYPjB/Dyka61RZrUL
	 a1z6332nAcVubijX14z+V3W84CDEjrSa1TNk/vrBfGhuWQdE7sNjpUJPfM4oZFbDfKC0G
	 iUmuuterlVIO5yT2CO/6bPplnDyV1dxFBJB/FnsD/G08hdh44r0OQ4uWHpyX9dSUVbmJR
	 juFkXinVsxHaD1PHjXV16WMF/DPlhU9dd5E8FxTJG+g3ZOMH3EjckiujfX63RZQp/fsRj
	 Txux1XRmUTfJLafDKyUGxx/EjBuMLeZjk+DQuKLJ936875fdf6n+CFBdEZjVzJDISEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636806;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=NL4j1luK1g81v5uKAf/hxR6g/WCdcRXW888awZ/c01M=;
	b=CUFgc+v4wku/9tKwwrszOnjmYXrjvKalYD/h3W4jEzZ83B2ttqTulQUv8gi9TkML6epk
	 2O3jttNdx51NiOlfD8VJ9q350EZvEWANCO8FlSclina7ozl3wDw6bwuNhwYDMdr+ZIBzj
	 A9L1s0icBkyT7cxZH9ll5uspR0uhBLimtjfI7ykaFzkJVlwAtmxdcI1WbZaCAlXaI2sp7
	 YxyerXXpvK2Ceav4LdABNzE89nAq/xbNzC63QMSsJXIbyGewRAcWS21D+QxVm+GjMSAt6
	 CU8zQFEaP9SM10UVgIo3W2YofKOlj3bnaXnNIz9TOLL0umq+tjG5SvcNMBfa95cEdKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJTIwkCJ;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53827606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 23:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53827606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJTIwkCJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797636807; x=1829172807;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NL4j1luK1g81v5uKAf/hxR6g/WCdcRXW888awZ/c01M=;
  b=ZJTIwkCJqQ+qrwXiq5s5s2kPWUuND5YDm6jNzZySPVuSmZlbZqXZ8TSK
   tbTvHPldr7noY6ZvuueLMXphCIlDHLT7ce2Usa4IODoimjfQGUb/MhZB2
   7/pHOm3Ng+fKIxAH0is65YFA2kBCC2qLCiWJ0zeZ9fHWbVHJ3RGO54wIF
   8DIXbP6yMQoeczCahY8HiaQCeNZN7SbPGOp2PKM47KLYtNH/MkISckjtV
   ViVOz6HAHzDdSKDiu9ZVu42dzMODFBWKp8dagZIYqDC9hrMceBvsaqwwh
   0wnHRTuhS1+TmIkJFwTAkodqQyIksQhw8nWS/NLEXydmALVgE2KMhDjTk
   w==;
X-CSE-ConnectionGUID: ZqIjb1d4SrOCoJD3SKwTcA==
X-CSE-MsgGUID: No0E3n8nSkuNl7GkQWCWAA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6815625"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6815625"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:33:26 -0800
X-CSE-ConnectionGUID: r7HxazAbTzCqY60qUsPizA==
X-CSE-MsgGUID: DhULjFwOSG2+1wRozLVYmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18153072"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:33:24 -0800
Date: Sat, 19 Dec 2026 01:33:21 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Marius Cristea <marius.cristea@microchip.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: mcp3564: Fix command byte corruption in
 mcp3564_write_24bits()
Message-ID: <ayXCwWpTZpXT9dpv@ashevche-desk.local>
References: <20261217-mcp3564-fixes-v2-1-aba03dd9fb43@gmail.com>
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
In-Reply-To: <20261217-mcp3564-fixes-v2-1-aba03dd9fb43@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 11:50:32PM +0530, Vaibhav Chahar wrote:
> In mcp3564_write_24bits(), the 8 bit SPI command byte is placed into
> bits [31:24].
> 
> As negative calibration bias in IIO_CHAN_INFO_CALIBBIAS valid range
> is -8388608 to 8388607 the signed int value is converted to u32 with
> bits [31:24], sign extended to 0xff. Because of this extension in val,
> ORing the command byte into bits [31:24] leaves them set to 0xff,
> corrupting the command byte.
> 
> mcp3564_cmd_write() returns u8, which is converted to signed int before
> bitwise left shifting by 24. Due to this if dev_addr is 2 or 3 the bit 7
> gets shifted into bit 31 which is sign bit causing undefined behaviour.
> 
> Use FIELD_MODIFY(GENMASK(31,24), ...) to clear bits [31:24] of val and
> insert the command byte as an unsigned value, preventing both command
> byte corruption and undefined behaviour.

Looks much better now, FWIW,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


