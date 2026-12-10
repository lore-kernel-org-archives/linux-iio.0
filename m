Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911450;
	b=KB/wQa88jWRcr95HP5eJ6hAO4sp5i01yKQwG6Q829Eqa2l8sg2UDNPKl3SibHIGJOWSM
	 rE8muyW+oCSWVZxYVhMArMjXZ5bqJXz/4QlDypY7j5aLO7pzJvThkpf/D1SXWdp5OUUrO
	 yvJfcEy4ME5ZCPWCBblNVLJCSn375z6e3bwfHTyw0qvI9TYG44oTpGNYXK8Q4GlGSiUxd
	 WIFeLm7INPkXM9ZL6e3oXSg6GkWY2aTR7VNUbBX3hCK1MWIAZVt79ntTm2ILata0DUONi
	 KkB9IfB0/xYVltr0i/ChHIVKIk4P0D7q5WcTNtyXzMpkSV7gTuWc3qRCDv9S9cPDMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911450;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=1PQ1agsFLhsKGa2hi2efkBOgb4+8DGc6t3SJNC8pIHs=;
	b=gT5oAoQruHHWLDoeaL9ImLaS6K9YzEFVRVmutVheSmWYNSZn/K6vwGy7PXa6681EH9GY
	 3gLjNvT5zjQ3fng7C6VoNqkkx6q9oVMygLxjp+KOifdfeKeU2Gt8mB3QCZIhQCQXCB+LY
	 TS+ZKz8saRkHOk7E7/eLY6daW6KGunuBy47PtIAXI93UZT41SvncPvcy/q3bqcJy8WVF4
	 Jbhh1HeRCl1F92WwYjy2ss5HdWpxS55bW2J/wpt1lXVg6ET5GmALAdKI+wvqQk9L57CD6
	 v5Ew2G8YZ4lmURiAa+tCQQZKCcg/dfpesxNKFY6Gx/VmELVTTrvu8Znvpcr0SW4m30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NW8QUqKC;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58277606A334
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58277606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NW8QUqKC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911450; x=1828447450;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1PQ1agsFLhsKGa2hi2efkBOgb4+8DGc6t3SJNC8pIHs=;
  b=NW8QUqKCKajivU0/CRrzERTHA5mvaDIlTqjQD/01g+g/rtYdqv1LT7VW
   7ra7N+GQPtQ11qWVnYZsITTfusioC6EzBTPzvE8aDqUEYe6MjxOunlcQH
   3j87Cn/DFwKIvdNmnwclLoHRTaWiuROkF02ptp+r+AiUnMOE/lenXHx2t
   HJ5hqSErYpgbgCRZEXsYQSqyjZa6lUVqf7Xdl2+0dWOhzl8Pq+59dh0KF
   VMGIs/GJp3+86sN3W/P7cjSBNo/vUCVGSHJlNzJL7sMMk6ZgVPrdceNw0
   xzB18yyhrC94ZTLGCclQtO8RoM/+S524hrXn82oA6m+Gh1M8dJN+8qVVN
   w==;
X-CSE-ConnectionGUID: JwYRtFnHQTqkKmx3lF4GwQ==
X-CSE-MsgGUID: C1HlGfoYSf+ntPHTt8s+AQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5758806"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5758806"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:04:09 -0800
X-CSE-ConnectionGUID: 9fv6Zz/5ScS7a9GDb6HC6g==
X-CSE-MsgGUID: +tQKwh2xSw+KGzdtjowFjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16009492"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:04:06 -0800
Date: Thu, 10 Dec 2026 16:04:04 +0200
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
Subject: Re: [PATCH v3 4/6] staging: iio: impedance-analyzer: ad5933: keep
 old values on failed writes
Message-ID: <axqxVCs7ZCLfmxRg@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-5-punnaysharma805@gmail.com>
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
In-Reply-To: <20261209122901.168754-5-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 05:58:59PM +0530, Punnay Sharma wrote:
> ad5933_store() updates the driver's copy of a setting before writing it
> to the chip, and keeps it if the write fails. The attribute then reads
> back a value the chip never got. For the output range and PGA gain,
> ad5933_cmd() also sends the failed bits in ctrl_hb with every later
> command, so the next buffer enable applies them anyway.
> 
> Work out the new value in a local and only store it once the write has
> succeeded. Use IIO_DEV_ACQUIRE_DIRECT_MODE() and guard() for the mutex
> at the same time, so the error paths can return directly.

...

>  	case AD5933_OUT_SETTLING_CYCLES:
>  		val = clamp(val, (u16)0, (u16)0x7FC);
>  
>  		/* 2x, 4x handling, see datasheet */
>  		if (val > 1022) {
> -			st->settling_cycles = round_down(val, 4);
> +			cycles = round_down(val, 4);
>  			val = (val >> 2) | (3 << 9);
>  		} else if (val > 511) {
> -			st->settling_cycles = round_down(val, 2);
> +			cycles = round_down(val, 2);
>  			val = (val >> 1) | BIT(9);
>  		} else {
> -			st->settling_cycles = val;
> +			cycles = val;
>  		}

With my previous suggestion (see replies to the previous patch) this becomes a
line or a couple of changes only.

-- 
With Best Regards,
Andy Shevchenko


