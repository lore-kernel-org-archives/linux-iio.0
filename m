Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317425;
	b=e3a+xC+qqQLfN2YtVrYSlnNu88ynuekRV6sHEWSc9Yk50JKD8ENKNMuE5KjsN9aQPn5T
	 meBsi+UeFgTmfb3VztqoZAJtsYHT0FNm4+bDKl14vhTnvPNFFGtd8hx0GAsr2EGgUWZxx
	 EEr9GVy397dr7J/q8pLp7tvsxF32//wZlDRwHZzQ6siH3dohzLw2bPWClCDvVu+0XHFXX
	 aSNOFIWopUqn/st9mHl4O+muYgvk1xjRhSAXk8k/cuKnw+vl315mwt2yZZgVX2LIh36WC
	 up1R6DnlBUMjhPLitPSXji+VegngAqEVobqw8+dbM13p1xt1H45/SGoBgGdZu1LjjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317425;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=LvKkXk+ZkIv8yxb33iFxwaSrSA4OM/Hz/cYnt1amn0I=;
	b=c0h/ICMbJ1+vk35FlOzI18TAVJl4wfscSlMRRAxwqPAUgq1/ncmPpzIEf+il/kcPTj2I
	 JEVfqOd2+n8fUOdlyu8AnKzsTzZAxwWyru/GGIVGbwyrVc81wMOHUlJUC75chM8wm5NtY
	 u5vkFWHWXVP2ngCG7pNZ5H+eK8vADM3HnGoMqLvTS876KBvR/mkJjAdaazUuxVzVXrMjT
	 BhrvRo8ziaULqI3WtBTr/7O1hXsJhCe2T+fgnqyjuoQhVIPEIKwxMGsZ4obPmZd1TCcnf
	 U8pNVNBexXbzxJquIJ432+fFOGF8ADbzejNamQgo7wlNXfZtedJeR/tAs+hBrKAAU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hlbLmXG4;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB9A606A681;
	Thu,  3 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB9A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hlbLmXG4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317425; x=1827853425;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=LvKkXk+ZkIv8yxb33iFxwaSrSA4OM/Hz/cYnt1amn0I=;
  b=hlbLmXG4Of5slVIQBkV9Wu2w+/kAYfbAzMSYY4HkH9C2QNyY+/teMYFf
   bgzub3D98vrfI9X6QVv4fL9QH34Bjrce/xSHAXqab2TzvEBm0zIE7Lu15
   AtevTRWVhN0ytS2QtdmiWwaQgRQUGSXJg6IFtEsCA5VxHkkWPAxd5eleQ
   NIbOsnjJmhUJ+eJmm2HJVG7qomHTCYIk+EwD0GcyoMbeywEISBZaWw/5m
   Wz3uhpXGTT/9JQkeNWSiiDEhFmxcslSdrOK41x00KTfXClS21GhEWr48/
   YJC2GXCBEgMjsJ7MREkWh7D6hIIO0dLXeozyJxr9sgCK98OM7uzlq6R8F
   w==;
X-CSE-ConnectionGUID: I0jZbXZeR9ayKqoTufWpww==
X-CSE-MsgGUID: BJLbR/WcSji0s9HmKFFQuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5166795"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5166795"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:03:43 -0800
X-CSE-ConnectionGUID: +K/GWWsASoyXTtONsmt7ig==
X-CSE-MsgGUID: yxfJF36aTa6hr1VI/BmhUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13893443"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:03:41 -0800
Date: Thu, 3 Dec 2026 19:03:37 +0200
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
Subject: Re: [PATCH v2 07/11] iio: adc: ad7793: enable the AVDD and DVDD
 supplies
Message-ID: <axGg6dpyLbnsvyLP@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-7-0fd64abe73f4@analog.com>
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
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-7-0fd64abe73f4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 05:05:39PM +0000, Nuno Sá wrote:
> The driver never enables the AVDD and DVDD supplies, so the device only
> works if something else keeps them on. Get and enable both of them at
> probe.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


