Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911299;
	b=z4zX9z/2MD0uNMag/XPKy5lz4jTnByHpv9IS/WhIXWPIRwuETc+MYIFMPjJYGQLvgT+c
	 V3MUHzZc0q5HpA6hUuUzPE9o+cAN2Kl8khpTfxvTzNltk9sQi4/+sbJu1hCpTX9+rrdjS
	 Ou5XTIqhGoBTxHGXIWgXp3AX5OLij+pJgmAAB2L6ddJjUqPO+zU+avfWqW4ReA2uFWb8y
	 6n5bI+TGyunvdYH7KbvswTqk2pSw7zI73KqxITzO2ltxi6UOZ3zbk85ZHz/we0eq8lhKj
	 6bf3BiitWSFLvF6yGswZtJDOpV/bke2i6tgiSDVayhgz4g2em5zR7i0vxkH2zjekGsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911299;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LYGJnqw3b+b8Ghz3ry+/0zhogRSSoNRKbW0c0We3ZLk=;
	b=Pp1djhGVTFIG8IWlpU+D9SqB+1jV6/jA3mJUf9474sOAq6A9lsAv7eJwEWBZDDuO10SI
	 14XbijbhYg0VBFrIrglmhPxh9wvRiMQyB54xhd733RLf1P/cA5u+x3eJ7CiaUUWapHian
	 GqW53WxFp+qM54t5xe8FcVxZSlasXysOp5UKQCNDtkEglhdsQTSsxtm3apWjV7/VNUAgq
	 AnFkEZ8VR7VKJlbgrlbZh0ZoTdodSQhocVGMyhafV1y4XrKsggnnhGBuQ9kpngZgwA+pv
	 sj4DL+IX/nyvR+oimmr8ChqoRC1ESYM+RyfYFhGYaJe3iw8gVGs9mIY4GGnO4YYjE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RMuTwtjK;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6A3606A32E
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6A3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RMuTwtjK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911299; x=1828447299;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LYGJnqw3b+b8Ghz3ry+/0zhogRSSoNRKbW0c0We3ZLk=;
  b=RMuTwtjKfAJzGvgSNlD0LJzLOCHDfZ62mTYCp7TyPclIpiO002AGYU3V
   cFurT7GNK6C6e2yDE7KUeIxnFgi2MEScNumu2zvEJC2tFgdgYN+3Yy0Rl
   f3wvoD+u8MNk5Ngvr6jvTkUwDcyn4skj+k4iX0aKopX08NhTTEA+5deo3
   8/xaAxXsFSl61dOFXlRXtaxkmzZjMBdBhlREDdrI9UdOpEDLWnDWw6PhL
   CaMFAG5VUbSkA7j6/F6Gg724cPqkmeOJVTlskSuh9EujgPIZVBjDxAgaU
   ZyH737Ew9wcwTkZkZDvaulsm+RcUZ4Ojro3kcWWRN93emnCs0wPpzEQ8p
   w==;
X-CSE-ConnectionGUID: wauFoUgqTdGJCd6/9W8ZVw==
X-CSE-MsgGUID: KamaUjnkS+OhfLLy6aEfEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5783040"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5783040"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:01:37 -0800
X-CSE-ConnectionGUID: GVfpU3SDRYO2hlpVlyLZ3Q==
X-CSE-MsgGUID: bAaSx3MwRPKtkGjCz2DtXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15614044"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:01:35 -0800
Date: Thu, 10 Dec 2026 16:01:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux@analog.com, Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v3 3/6] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
Message-ID: <axqwvCglZQjcW3qT@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-4-punnaysharma805@gmail.com>
 <axqv_LJt1mjvQnqw@ashevche-desk.local>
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
In-Reply-To: <axqv_LJt1mjvQnqw@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 03:58:25PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 05:58:58PM +0530, Punnay Sharma wrote:

...

> >  	case AD5933_OUT_SETTLING_CYCLES:
> >  		val = clamp(val, (u16)0, (u16)0x7FC);
> > -		st->settling_cycles = val;
> >  
> >  		/* 2x, 4x handling, see datasheet */
> > -		if (val > 1022)
> > +		if (val > 1022) {
> > +			st->settling_cycles = round_down(val, 4);
> >  			val = (val >> 2) | (3 << 9);
> > -		else if (val > 511)
> > +		} else if (val > 511) {
> > +			st->settling_cycles = round_down(val, 2);
> >  			val = (val >> 1) | BIT(9);
> 
> Not for this patch, but I would rewrite the calculations using plain decimals,
> or using definitions and multipliers like 2 and 4.
> 
> 			val = (val / 4) | ((4 - 1) << 9);
> 
> 			val = (val / 2) | ((2 - 1) << 9);
> 
> See the pattern now?

So, the all three can be combined into a single calculations.
For 1 it also stands

			st->settling_cycles = round_down(val, 1);
			val = (val / 1) | ((1 - 1) << 9);

-- 
With Best Regards,
Andy Shevchenko


