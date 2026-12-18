Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630203;
	b=YV8FrFrjySwF01CynmXEUB2oFmtYWxw7bzax8co9HWnnEDNo1UDx1/Tx6lmPyuffGhFp
	 ekYWs20rJA4+450CNV4464r1CmBrJqfRgPLgAnHnDvVZNh5U4DAwPiPNR+/BSmmCl8wg0
	 6TYZzIvShH7L5yCPFy/XTgBzNkpYQ3KPRatV22IImR/WfT+dJeVQH0Wuit3L4g7mdufZx
	 oXZpFKsLUnN/tvU0O+dfeWqe7tsdaWS2EnW9Q2a58TITTw5dLWW+B+9IDAItRbpzwEgNq
	 KGvCJdPrgbfClunKOFwoIPu1gYSxiHhd+hU+Lg4xeygP+uH5MsTs0Edx4JhytiSQbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630203;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=oPXcE/f58MoksX7c68vRTphpvsSyAWmYtgGiNyj9U40=;
	b=WXWTN5qpcxpIPLdt3B4i+c0AiZ/8RZQLHbxJ0imRxfp2DQ+JJfmGPwwSQDi0xSIks1xA
	 6UGim3N4gN5NF4Ow9uOWEysgrbueFRh3iGG/dcXeCs3Jq0YjycAlUWceJepiW/vqC0fLL
	 t3OpkGq3mKIfflyAXn0CvRCib7UK5enZUXruJLyXlybLYYDvM9b9rGxIrkU1B0cqjdMIJ
	 SZCbLP/817U9UknXdhd6PA90yGZO6rUWU7zHsVBms6GdaUHwpfE0i3pZo9cAMmj2Ki1rD
	 ygtww0gF54J/dDAZuq+2ktFDNlgU4BwUFPCZQoXdTZq0MJgxRtaBc+PO5i1r1x4ww7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNPRppzJ;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B708606A32D;
	Fri, 18 Dec 2026 21:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B708606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNPRppzJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630202; x=1829166202;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lfkcj1RNh7xP3f9GJzNqnfO2sxvO72FxPp14voUPm/s=;
  b=KNPRppzJ1hDSJadDc5hB4wFv0jam//AxB9IyQ8pT+z3TAiRdQ9nxd595
   tzKnhB+0j76kO+sqRvz8WFEudYajxbhqh5n3dl+Lj1mKRKLg63PD70y0B
   qTokLtECEOEYMIe9wWIVQJrey+A+/gpL8DWsLoQcLhP9kc1vpS4F4H2NH
   74zpzjANGHWn3fZ6egzOUlQ52ldgwf1AsbKZ13qlQmKdIjP+278o8E65w
   TDPBdE4UCf+QAcE3H9NBnX213HSqoLb5+jCkMXAFI82+iAIwfQztbT5Cb
   lc2Me38umCQtyKOP1XLWeenZiN4PE/aQUdPSew5N+MFv2LrX4hPm2SDX7
   w==;
X-CSE-ConnectionGUID: jevLexjUTeKNI16CbUJdAA==
X-CSE-MsgGUID: jhOJVwlpRo2+lOAJkxHXFw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="876172"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="876172"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:43:21 -0800
X-CSE-ConnectionGUID: 29pF2ZNwRUONqWVT3/8NTg==
X-CSE-MsgGUID: MO+TxW0WTjKlc4DP9wyZYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="19835493"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:43:19 -0800
Date: Fri, 18 Dec 2026 23:43:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] iio: adc: ti-ads1100: fix unbalanced regulator
 disable at unbind
Message-ID: <ayWo9Z3M_zi_3ghE@ashevche-desk.local>
References: <20261218193133.34932-1-ayushkumar2.0ds@gmail.com>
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
In-Reply-To: <20261218193133.34932-1-ayushkumar2.0ds@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 01:01:33AM +0530, Ayush Kumar wrote:
> At unbind, the action of devm_pm_runtime_enable() calls
> pm_runtime_dont_use_autosuspend(), which runtime suspends the device if
> it is still active, and then disables runtime PM. When runtime PM is in
> use, vdd is therefore already off by the time ads1100_reg_disable()
> runs, and it is disabled a second time:
> 
>   unbalanced disables for regulator-dummy
>   WARNING: ... at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8
> 
> Without CONFIG_PM the callbacks never run, vdd is still on at that
> point, and ads1100_reg_disable() has to turn it off.
> 
> Keep track of vdd in the runtime PM callbacks, and only disable it in
> ads1100_reg_disable() if it is still on.

...

> +	bool vdd_enabled;

Can we use regulator_is_enabled() instead of this?

-- 
With Best Regards,
Andy Shevchenko


