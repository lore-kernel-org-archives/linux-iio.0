Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002753;
	b=hrZzN7qEvzTI7vw3837KQKCdVgfh8efCwPAvI3hWxpSCOnP206ckKdQnJimhlWXOR4jz
	 aiUyVusPbEuXiXykaQbffWvTF3eOLRYN5v4XLFTRJC4c/88/+SVizO1a7/kjDnoxd7KIY
	 dnbKY0ETFeY6l++BW3ztG5cusnp5Bm+uTPV3yuwfpS1jTkIur3aNLy5HdEMrTIO6CU7lF
	 Ycbz3s6dM6LO9tMCcGnxW/ZnUoRMdJVHFgfQFml5bQvmtmBfyM2AYClc14S5s1uDqCHtF
	 RE1M/oNVtITxpLsJLISNpE1IlIoSCQ0yXi2Cl97rC/nMIFWjVJbzgCm0mvH9364AylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=RgeJVuPKLIFp+uKyp7W3eD6X3I+0P8weQkRVQcy8hyU=;
	b=dhrY0eYIiE0osPeNC8BCu4qiX0wQRF+4AgiORcCNAu8wlrziO+ZphZY0CVoT3qC3fNe9
	 ijB0u3g81pheIfPeIamvX5OIiB+BlN6KaRUI4yoVnpjzOyvxzHbVoSPjCGo/YvZ0TGiZp
	 CTkUfNil5zG8KEMxyOSYNGRd/tof0ykEpEdIm48fyqJJypLfefD+wH3yUqAVJvsAoa4t8
	 uRP5G0tsIu+1izG6b4UBVtm4EUa4FoHxWTl5AXJA40IqNeLNSHpQwty6CxG5rPvut3ZyQ
	 7+cbaI9Ao4ngb4y7XiTMK7p3k7fZ7vlMSBV7Tg9lOn1ifIGLSaCv+PLExiLkWwoMJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Gh55t/Mo";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7D8606A31A;
	Fri, 11 Dec 2026 15:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gh55t/Mo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002754; x=1828538754;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RgeJVuPKLIFp+uKyp7W3eD6X3I+0P8weQkRVQcy8hyU=;
  b=Gh55t/MoFp/r9z+GSlQiKJhhVny8iOJZ/s64OnY2sdYalf00ee93H/Ib
   Sl73pb2qX7mTCXicIu4ha5h2KQYO23ud9DZeDaI5ula2//wlYpyZI7bpS
   UPse281aA4FVspEqSq1YIPYrOyQMhcTFdBXX1w7BxgxIiMLTDEf39W5b1
   aPI43z2G6Kt2Fu0IUrRf4UT4+AvjbmsLTcsQFFURncTmTQKYmbVtHtF+e
   IjMwo2M0ucTfqlLUKZADQTA++zm71Fe827ybtBRypRQVDigwjioSkkUyg
   eDxETB/cGkYTZnvlJi024vzaHhri6YEGt57i9ZeD1JHDjXV/W6CXco3Fr
   A==;
X-CSE-ConnectionGUID: akV461csRn2tZy+/5FPv4Q==
X-CSE-MsgGUID: gtGLAiTSQY6+4WcGYTK+vQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5932594"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5932594"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:25:53 -0800
X-CSE-ConnectionGUID: flQzkWCtR7CQTKc0bAAHzQ==
X-CSE-MsgGUID: WW106Or1T8iLvXkU5yrdOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15658609"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:25:49 -0800
Date: Fri, 11 Dec 2026 17:25:46 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, Michael.Hennerich@analog.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, songqiang1304521@gmail.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH 0/2] iio: adc: add AD5940/AD5941 driver
Message-ID: <axwV-vUhQqyyX39u@ashevche-desk.local>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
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
In-Reply-To: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 10:28:10PM +0800, John Erasmus Mari Geronimo wrote:
> The AD5940 and AD5941 are high precision, impedance and electrochemical
> analog front ends with an SPI interface.
> 
> This adds a binding and a driver for single voltage conversions on the
> ADC.
> 
> The driver is a forward port of the AD5940 driver written by Song Qiang
> for the 2019 Google Summer of Code, which was only merged into ADI's
> rpi-4.14.y_GSOC_2019 branch. Song Qiang is kept as author with his
> Signed-off-by, and my changes are listed in a [Jem: ...] note in each
> patch.
> 
> Tested on an EVAL-AD5940ELCZ and an EVAL-AD5940BIOZ with a Raspberry Pi
> 4B (6.12 based vendor kernel).

Cool, but why a brand new driver?

> Datasheet:
> https://www.analog.com/media/en/technical-documentation/data-sheets/ad5940-5941.pdf

-- 
With Best Regards,
Andy Shevchenko


