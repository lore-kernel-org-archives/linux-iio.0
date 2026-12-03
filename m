Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300376;
	b=UQcKWGQL2bcS/OzWvmsC9ikWgTzmHowMaizVe+lmypZ2SCzwfm0E4TTW3hjrYl5JcDqR
	 Hfabe1VX5LZdjrYfnIQKS4ss5/x7YOYJ/eSA2XxC94FdbTFd2CNi224Dh/qOgbbTdbqaG
	 Y5OZYnyXo4RIvZWAsiRvmsjyjKI3iwZVd4nQL4UWdRcKJ8/GjWVmt9kn3jky6OemlaQB9
	 AVX97T1HxywMwE8xwaP+4iLFvbdhs+xOxCXzK5cd2zEvMihC+zL/3YGYWExlC3jaDwpvT
	 08szSSXyUaWfXmZ0tZdigKqbbTQ+mLFy2YcFrhd/ODcNSIYx2pR6vLpEKyEFyeQKJVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=xTabnwWvdwLtWpuvqumGrLFslX8nhWlcnhcb+dC4o/E=;
	b=jRAWWIaeC3oj3xqYZa6FUEIqI+jn5gqdArOaQC2pbnhL36P74DY3rpTpJmz63LQJZucz
	 JIX6ALHmMH5xRpN6m3qal2PS99F+po4SK5w4s6XhPknGwUZ3LGmKlQEtD987glVTrhqsG
	 W0FRH/SRfehmNLWK6vOEXVCfhEEyltHGRg3V/vuKUwfH8l6ntdufF2dZzNwHuNBWvRgQg
	 d9e9t5M1Fnhm1i5MMtqLOuPfg4pN6xnGK4IguolbtZjZlBXY+iaaE2c2XLpoK/9qf2YYd
	 6rP4o0vSVAMYGHnBI7w6cHD8EEulb4K6tI6ronhX6zKw+gV4/YDl6WfA/9zOfjHqohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Su0FuCnG;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3AB606A32C;
	Thu,  3 Dec 2026 12:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3AB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Su0FuCnG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796300376; x=1827836376;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=xTabnwWvdwLtWpuvqumGrLFslX8nhWlcnhcb+dC4o/E=;
  b=Su0FuCnGi/fHbqp0yXtd4pxdHSFTp3lRLvbja6IuiJHWdP/RAz4zRI5q
   pMmW4zvh7Jcrv2uJBcWT8f1f3+DAmQtbEAxoQ3aAn+L6TMCvwN7Dy6lib
   i3c+U0UshEOm7cyd89VGoEcFtbaIRoSPEftQYm3Ief/LDy5pUsR9E/pKc
   SHtRrAUNORwLkvRng6X83n5oIlKNJEaXAQtyFBPT7+8CrtiurdDXJmds2
   NgSfx5A/pTOFu0c1lwbOmzVAv5R4iArPrb5kNiAa69lPZcm6l2iwiXsYj
   YBrKtnjSCTvw0rNu8OX4SYIK07MVMlQRAYy1CJ9YoR137D1pLGH3gmS8B
   g==;
X-CSE-ConnectionGUID: KoRROf5+QbG/ZNMh22oYUQ==
X-CSE-MsgGUID: inK5e1ZsT+CU454m1rka0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5165442"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5165442"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:19:35 -0800
X-CSE-ConnectionGUID: M4iVvRb5S5CYC3Pczi/F9Q==
X-CSE-MsgGUID: 02uVEZPJTVaWODTGzYlTwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13838023"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:19:31 -0800
Date: Thu, 3 Dec 2026 14:19:29 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	linux@analog.com
Subject: Re: [PATCH 07/16] iio: frequency: ad9523: move the platform data
 into the driver
Message-ID: <axFeUYAh53pXRGuk@ashevche-desk.local>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-7-9aee15b7a7a2@analog.com>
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
In-Reply-To: <20261130-iio-ad9523-fw-v1-7-9aee15b7a7a2@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 05:37:05PM +0000, Nuno Sá wrote:
> There are no in-tree users of struct ad9523_platform_data, and the
> driver is going to get its configuration from firmware instead. Move
> the platform data definitions from the header into the driver, so that
> the switch to firmware properties can be done on top of them, and drop
> the header.
> 
> Only 'unsigned' is turned into 'unsigned int' and the structure
> members are no longer tab aligned, the rest is moved as is.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


