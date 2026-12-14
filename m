Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243438;
	b=SYXelrhW76avqzOeWSVHrd7pxh9Xd0LZ1pvGYhVxBfu6ZhAErWAxk1en/J5oS8gKc4cz
	 kD3GHV5O1/V1a1RZBJQstdpHx2RYxn1vwOm95UEbIzNirnYXqyF1OnRDr9P5oPfblXTEY
	 7tDLcMRFpCIFooG774Syb7TuEXxZsA79zhRDrGQvG+PksipefcFoHRGJF21+YYRw7HDiq
	 Misv1caZZOaypqefhwojXBabaDXoHIcA66Mau2ymmNJBQIAu/kBhdM8D7tN5auiu/0Nwj
	 JfZ6gtt+XFG0HuDpbjq8w1r6VqlOPe/2YYme3h0n6WsMlI8geRh30SiNbZveHMs0+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243438;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=cf5p9IjjTI9ZgAX5S0SHG2vfcLyOtLVAehzydxVATYg=;
	b=WlF82ohwy7y2ft7+cglbsNaqSEqbeDifG/rc2ztR4AoaW7iEVImAIqliArnzYfddI2IU
	 Ye3IJhO+62ge6SwhaLSgE79j8zbbCuQQCkApyW+7mkE7yNXbf2tuJzLIHIztuQw1dAHMH
	 RBIGbx/5RZZlHUuPdNyGxwtFFd6PxP8tMCHi2ahC2+S3YhacjMYM/KZgH02n8YUEFWCLS
	 dvPviJhrBPct+PSrdKuZsVhTfqDOz6MVRjukPDdwklgbSQ+tIQeLv2J4BuQQ8HKGBXUe/
	 4dTHO0PReNK89Pcluqqn/wi4kw2HWq7CaFDOYLMIFyh9DfV7imLchZApGPUt5VtHy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jzVpRlXC;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C26606A31D;
	Mon, 14 Dec 2026 10:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jzVpRlXC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797243438; x=1828779438;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=taDeyK6e4wSq4cj4jU4H7bmYtynZLAGDo3fuerLRySE=;
  b=jzVpRlXCrklaggpUbmDvUKiI3AMYJv7yEMqtAsb7n2hcljVA47CGtBtb
   6p0d+UlXA+AzWVCBpFoCrBE+Ya/XqebS75qD90IB53AvKSdiW2l8a0bbR
   1QWxaRvhzkMvrtn3L2smhMpYl888Xg+GLMP46UX7LAx0EgTO5P2xbF0Gb
   PITNq1y8JaWF0clajkX+J6iqyHnWNau9WAwBr0fIutvUE69a2gz5i7Qgo
   5mKiNCNAXOoksaAqKBPt3OluqWxmUxhi+4UXU6rtlosCnYcffCS/1Q45E
   TKYIrLAvskw9Bud6hw9jWfUlys4OTjgvzKD0VlEC+O44QPN2eFJ+2FThA
   w==;
X-CSE-ConnectionGUID: j9NPhophQpe8+vXPI74dBg==
X-CSE-MsgGUID: 9qvhm0TFRFuMI77qtMTlFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="574587"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="574587"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:17:18 -0800
X-CSE-ConnectionGUID: SHIR0CsNQECEseWGqT5OTg==
X-CSE-MsgGUID: jZdklle/Tc+nzz2IdFEVYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18569509"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:17:15 -0800
Date: Mon, 14 Dec 2026 12:17:12 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Carlos Song <carlos.song@nxp.com>,
	Adrian Fluturel <fluturel.adrian@gmail.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] iio: magnetometer: mmc5633: Use DMA-safe buffers
 for I3C transfers
Message-ID: <ax_CKEgVoC4Ytgfq@ashevche-desk.local>
References: <20261213155700.3055130-1-lee@kernel.org>
 <20261213155700.3055130-2-lee@kernel.org>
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
In-Reply-To: <20261213155700.3055130-2-lee@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 03:56:33PM +0000, Lee Jones wrote:
> mmc5633_read_measurement() and mmc5633_read_raw() pass stack-allocated
> buffers (data_cmd, status, and buf) to i3c_device_do_xfers(), which
> violates DMA mapping requirements for I3C controllers that use DMA.
> 
> Move all three transfer buffers to the end of struct mmc5633_data with
> __aligned(IIO_DMA_MINALIGN) on the first buffer (since all three I3C
> transfers are strictly sequential under data->mutex), and read the
> measurement result out of data->buf while still holding data->mutex.

...

>  	case IIO_CHAN_INFO_RAW:
>  		scoped_guard(mutex, &data->mutex) {

Use guard()() instead. (You will need to make the scope for the whole case with that.)

> -			ret = mmc5633_read_measurement(data, chan->address, buf, MMC5633_ALL_SIZE);
> +			ret = mmc5633_read_measurement(data, chan->address,
> +						       data->buf,
> +						       sizeof(data->buf));
>  			if (ret < 0)
>  				return ret;
> -		}
>  
> -		ret = mmc5633_get_raw(data, chan->address, buf, val);
> -		if (ret < 0)
> -			return ret;
> +			ret = mmc5633_get_raw(data, chan->address, data->buf,
> +					      val);
> +			if (ret < 0)
> +				return ret;
> +		}
>  		return IIO_VAL_INT;

-- 
With Best Regards,
Andy Shevchenko


