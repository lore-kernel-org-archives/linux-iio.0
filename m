Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395920;
	b=O/SALwEBQRZMN7ECN1ZJhWj9YE2xaFFsLUn08o00JlT2UkpF/1lkrJqom6MtxGQ+XjH9
	 ZE6MYGC6u6Cs2JOVpV1WMZmlS9rJQ0xku3QFZV7RLTT0za2fJyIcb1bQD+HESR/4cZ467
	 J7twiUmj0qSRFlV8CwrHbndleOXVn0+fvE7uC2hPKei1Gvar7AvUyNmzCHSdzNLEf3JEe
	 Fu2Y2Q7RWx4Z3ntomOJxelkrh2FskyUXA98B2CRG3Q02MdlMTrIm7yLwzknRuFnujIYhE
	 c0SSN0FgWNvbl0NFDqvwbrWAZ/xWw7hKqXKlbRAE2RJyHLVobolZKG8hKfAHdZu12ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395920;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=cyDkzbf8W4aFVM7/uh4acTOgI4vzxFn8p4hfgL5GUfw=;
	b=ZnW7TahX+2r2y6sMnDdGR6/3YV2yMVTRf2BubboH6pVmcae2KkD/lkMo0I6bplgiV2t5
	 Q7/JFvyvTFIpksOybnyE4nFG001dmeQfWBYj+67YzCK13Qw/YbZ3rhNXeZrjkL8WNYEom
	 ZruIve+ddDsj9lh9UHsSepEV/C6iFttREWmjzG2bK1dNBfdn/FZa1r1ac18gUJKgW2oox
	 zV5YjprMEZR52WxvEPzD+9cbe4WYDBn6Ptgg4QcXt2rDyM9z0ec3N0FJxiuGTzWQa6GgL
	 yPoHt4BHjrZK7WMRy2j5yAhaR9NjDBtSvBxWxePuQY2gSKZ9+DdEddc3tGeYiIrxfQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpjEN0QU;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6DF606A32C;
	Fri,  4 Dec 2026 14:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6DF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpjEN0QU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796395920; x=1827931920;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cyDkzbf8W4aFVM7/uh4acTOgI4vzxFn8p4hfgL5GUfw=;
  b=RpjEN0QUVLPGcGXsoyNw+0TxqMA8GB1+7VZVZ2H0k0Ie5EZBpowbKwBQ
   N/ZGhp7XaC1MdV1VAl1wXBmoYleBsFrvY3WmLZdb4DKV2JRGF/ckwYmAz
   Caajk5avuYnkNB7b2RP3/gqicDc2WTt/MYzznpxFV2PUU1+QtVu9hmq5Y
   TPphGVaHILnyBrk2H6BC69LarKmi9RZxl/oVkbGQu1uEA8qBDVElJY73U
   GySkvYfdb7LgRzTNYa6aJcYPziMEbCbb6UT/EZYkfapUEFeqlSnYjsGP8
   HkQLLALDS+tuXfVGUBSv1VKM4Aq1SFOU5R9NkstBvDkNLkF8f9VMawwwD
   g==;
X-CSE-ConnectionGUID: KiC6tEfvQYS9niEoPe5u4A==
X-CSE-MsgGUID: AApD1WIyQbu6t2pa/U7xVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5264846"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5264846"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:51:59 -0800
X-CSE-ConnectionGUID: gg3b/1vsQlm1spPpzuDiEg==
X-CSE-MsgGUID: /rGGXCdDRZ+b6xTIADp1MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14350053"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:51:56 -0800
Date: Fri, 4 Dec 2026 16:51:53 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Maxime Ripard <mripard@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
 1000
Message-ID: <axLTiX7d6VUKpopD@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
 <20261204143302.3aa7b7ed@pumpkin>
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
In-Reply-To: <20261204143302.3aa7b7ed@pumpkin>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 02:33:02PM +0000, David Laight wrote:
> On Thu, 03 Dec 2026 19:30:11 +0200
> Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

...

> > -	adc_clk_khz = adc_clk / 1000;
> > +	adc_clk_khz = adc_clk / HZ_PER_KHZ;
> 
> That doesn't seem to be the correct name for the division.
> HZ_PER_KHZ is (named) for converting between Hz and kHz,
> but you are converting between MHz and kHz so it is worse than
> the literal 1000.

Can you elaborate? adc_clk is in Hz, and dividing by 1000 (HZ_PER_KHZ)
we convert the Hz to kHz.

-- 
With Best Regards,
Andy Shevchenko


