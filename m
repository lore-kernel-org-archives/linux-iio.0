Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661213;
	b=p4OGT6CteWHvh5vv5V2IMKNfX5Ovqd4NwoC9pByYC85lSPjdKU12CsGKTOVvnxNntr3L
	 iGCitE4n19HL/KF1hoVRF1mrsnI7AVg3lqOJYHWMAw9KoTgjB+Q43T1qAg/CvKbVcqayM
	 mG+jrenzbtTn8MfVceUx2hdC/V2EuuswFCv75hwhus7ScGgBfUPD64isDNPRZB9PJUxf1
	 qcJEuaBjPRyM8hveb1DUzyEz4XuomrEpTaZ0MuF63wk3NM/doBevPMwd5sCAT+QaOWowv
	 DI9y2vjXPT3nRrn1pHwKalWNbZ1Ar6V5iCVwxCBbZFkFcacbTLQdLeNOXyrCKeQpvZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661213;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DawTjVqfdqXRricZz0dLlwLSZoNJ/DjPlPK5GSsqrzY=;
	b=sIdDtw48JuTqO8Y8tizQ4Z11XCm1SECRl7sh5edwSF/1+yyOuLi2SZj4/iDKpGIncvlE
	 yjU6F3mPfhm43OFCfPKUklWra7dSm6DbU2NV32zBPauz8YZTiUiqax5aL4XiH7941fkFd
	 n+h9lOjH9hRlwmSu9nvhoBV3w4mWR4MV5JBgbWFBWox+gzf+uSNf7ycokH0CDLcilCljZ
	 d/PMBNyXDP+ezv94Qe/quSf5n78H36dB0tgXesgByqh3jg3zBgUxXv637LV0CEcn3pzl0
	 AwZ4FdAI7AbLGg/ygoz4Iw+VpvDNYcm/ixIm+rXJBY26gQ0YOIQj7x3sygSMsXKqqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBJ4C+hA;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0F9606A31D;
	Mon,  7 Dec 2026 16:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBJ4C+hA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796661214; x=1828197214;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DawTjVqfdqXRricZz0dLlwLSZoNJ/DjPlPK5GSsqrzY=;
  b=OBJ4C+hAwnGlbhpW5gdYSRiqnJZv1KAp1hgdj05dZ3vBAzb5I/JpTMFr
   tN/qEm1+luJN2oNP54iKW5J6JlU9ihfG0Wi9yfDe8FlO67WyFtcxMjxqc
   TlgcoyuM+1JwE9DID69ADYXaJ5xJSd0FefTUaa9H5UUtbZGjYFT+xTs99
   e6hRNaIboFrCpzWNsr8i9cDwmam4vqxIHvY7Gu9+AiATxSKWXZVrUtRMJ
   nLyj2Yr1TwSR0rvl9/qxOp602MFKeUAJSKWWnVFdWuobdBhMVH8pJnfJ2
   hXvqA5kqwRUVfoPIprG5BPSY+jGo+cQ6U/2OIKigTOfqe0LQcb2YirY6f
   g==;
X-CSE-ConnectionGUID: Rfgz99rpRHqFx30v2NTaRg==
X-CSE-MsgGUID: 8ptNMT0LQtKZCIlHT58cBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5622527"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5622527"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:33:33 -0800
X-CSE-ConnectionGUID: ZFS3otPORB+/4qp5aR5Hkg==
X-CSE-MsgGUID: ycqqvb5DSaOnEJVET0H6+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15332799"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:33:30 -0800
Date: Mon, 7 Dec 2026 18:33:27 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: aurelie.fontaine@tdk.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] iio: magnetometer: add ICT-1531x driver
Message-ID: <axbf1-btM6ZbecZA@ashevche-desk.local>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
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
In-Reply-To: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:17:08PM +0100, Aurelie Fontaine via B4 Relay wrote:
> This series adds an IIO driver for the TDK-Invensense ICT-15312 and
> ICT-15318 3-axis magnetometer, connected over I2C, with device tree
> binding and documentation.

Why a brand new driver?

> The device exposes raw X/Y/Z magnetic field readings and supports
> configurable output mode. The driver uses the standard IIO magnetometer
> channels and the triggered buffer for sampling.

-- 
With Best Regards,
Andy Shevchenko


