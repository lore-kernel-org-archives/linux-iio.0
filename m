Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318812;
	b=vw9aB9NUDYZzrO5EEM3jFgmyLdazBzytD+jSkLeBJnWvbZJ+9mh/3u9WUZA2N6x0Whin
	 KyJhGLeOfoaOfgiY3V0RPm/UhrAqsvpqWFipPlKtUuYGiCgm9fbz6PXDn1uQM58NLZ/jW
	 Trvp+EQnr7hnskhfnsSBECN0HFf2iGShf38elxVA3J8DUxN20eO5Dib39biuAXfSXgKrS
	 8PIjlMghv54oeMUcvEjozf0I1mulvEYPWUD2Shg8h7glxxON3R7JhCAdTQ3wjOUXYFCGM
	 YO47oiPNWTixNORt1dYrbVWx7CXxcnRbTSDwnxmFWUnvvoH8Vk8N8KjnM9SZrXNFaow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=+YjRAOm8k6E9KZ/GNF2tE85o4R9Va0chK81j8nreNPw=;
	b=S+Xl7IJonbSHgmPzUNF3AvlMmBfo60Ebxcfm7pYzGHXBTb8yHwxVigP62vkQL+l+ADMZ
	 TEdtYBY4YpYeusuosc/5ohLkHQuCJ/qgpww2fxqEzb03y77T9aDVFEj3BJLa6QBux9zqU
	 W366sebHhbNZAYmjvHtkEBaLHYCxsstwS6SmwQFnNCeiWK/MF/veUN2lWzEE6rjvEaVDH
	 BpUoxmFJmmoBkqXXWI7fAwyOz64ABBwf9MKb6AWr7uSJR5MYazjFLb0zHkxZiN4Jjc5BR
	 CYJjkxKua0D6kYaCimZvB16MeeFUMges569Uk8roRuyRtfjgg/qySg7s+Nd2zZGgkmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iDBeS/Af";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16FE606A330;
	Thu,  3 Dec 2026 17:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16FE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDBeS/Af
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318811; x=1827854811;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=+YjRAOm8k6E9KZ/GNF2tE85o4R9Va0chK81j8nreNPw=;
  b=iDBeS/Af+5GRGy24FS3ZyaARRKeZYlX9q7oP/NEkBr1Dm/WocQcuXcFn
   Qp9sUwscbc+83kGZjk9w3UyUdqueNGVkGMIv/WCA4qEQrAp0zJB80qsxv
   1rmlBw1DWgWo6IUbdKLvMXwrRZi8usvVnLzFR4sr/wiCBKn5hBPoXfYHe
   Zd2GpYz9J9QrscTFOdDLHclTZfUb46qBg9+AYXl3VgrgYDEvGZV63HyPP
   iBVVDVFJrWScB4erXq1hy5r03yPs4Lh59o5r543JYEd9ZBWmbsMquCm8E
   U1FQahqKPTN7cEOdzadl5vS+7ykpi8+j6j9xrKVfV4hwIoXFntB8QoB+q
   Q==;
X-CSE-ConnectionGUID: uT3XC8tSQzaKVc1cy8kUjA==
X-CSE-MsgGUID: HV/i8/gJQieQ2gNLV8ryMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5294623"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5294623"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:26:51 -0800
X-CSE-ConnectionGUID: 4k8DCwv1SxqtFCqomZOnPg==
X-CSE-MsgGUID: GcgH/+xeSlauIR1Vf76vUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13725061"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:26:48 -0800
Date: Thu, 3 Dec 2026 19:26:45 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 09/11] iio: adc: ad7793: rename platform data to config
Message-ID: <axGmVZVFI5KutNpz@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-9-0fd64abe73f4@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-9-0fd64abe73f4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 05:05:41PM +0000, Nuno Sá wrote:
> As the configuration will no longer come from platform data, rename
> struct ad7793_platform_data to struct ad7793_config, and the pdata
> variables and ad7793_check_platform_data() accordingly. While at it,
> fix the alignment of the lines touched by the rename.
> 
> No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


