Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913203;
	b=ask046PG0YMDTyk4f/rnlc+WMo9jZ5xygEshREDH/Lu5ICybCmvV/Ow8Q1qYxKZZsidH
	 KHT0y5boTl2QumruAHHF2CAMsBK7qz6RHxOT6KxT5aDKXKIvw3YBVuJ8jtrNmXBkcEbqh
	 CP0GXAPdPu/Zjdsgz+JC+h+Sqtbv9EnrV4fCMjoCDyiL5/QRFAAvI2YDcT+c7IU7YyY9Y
	 PmAbiISKUxDbGk4S/WZWpOSlbhIlvU9ZqjxC3OYg2vso5aqaJceHlWMRRtYNRHs3UzT6i
	 08mZVUgF4lRLkQd3MJhRbDrOT/lrqHzDhnmLkhOz2Tv3babpDdOfCUuWalElYaAndDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913203;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=AmWUcHtDUrMT5y+zVQ+n9zwbEwlyLVKdVXd5O8jOxfc=;
	b=3Rq8hCn3dCdxLGkV9bzsznu+rfCarHulXdtHfvlijnN8B5t1NjVlxvIT/8T21jAK4Ti9
	 L9nuztZpKV7o5Hieypk6gZ0WR1NXz/2Pzol5nbqJQwQ44FUtvzIkOAHV+CejrWNwcSTOC
	 fQ/Q087wlvDr9PLgsEdYiKU2qqDH/Pat1U2IAPpFUEqIetrYy2GGboG1MDqGqa2fSNI0V
	 lFS5JiV29Yw+sXZoaLRuv5gfHp1tJGbxJ9Pd7SZBJKlPq6s2Dciue6ROWsfiLmAWZFrn0
	 nSmqsXcdxrPcVxGVjXEibNlqTla4INZoELc6NZYSkp+1WerDGoIJSndyn85e7DmWpKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Dm/R4LUn";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D49606A327
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D49606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dm/R4LUn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913203; x=1828449203;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=AmWUcHtDUrMT5y+zVQ+n9zwbEwlyLVKdVXd5O8jOxfc=;
  b=Dm/R4LUnKGQn2tmMCHz2l7quFrGkzDT82xraQ0X93umKNXBblGxs9QiU
   Sok+3bAUhCb/UxdMYD1q8xvJTzA+ufo4XE4zz8ue0i2juNHZsmE/PMoW/
   t2skOth2rxlSNxO23dpV9wDa11a+pbycXyCUpHKtSaslSPQbmUgF9iFz/
   EPXRyFoadFYLAXw2S+ZCoBA3Su8Y+vny+AYphcTPU9F7rnR2+0wLtIQhs
   sX9QdWnkyuhA2l2rE4aeFOmSUxJRpTDvOIg/Kt07NpC4rUQKCm/2UBI/3
   vCq2TIH4y6TtzhVUfYb2Hlx+Pc+cmFR7POuZwV/+p8SGRRnQJTuRy1KHN
   Q==;
X-CSE-ConnectionGUID: 2ado9oCPSE6aTxN1Iok+eQ==
X-CSE-MsgGUID: IbJw5IYWSVaONBhVPhVhOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5917517"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5917517"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:33:22 -0800
X-CSE-ConnectionGUID: JwCZStUJTQSf9wmzVVeWiA==
X-CSE-MsgGUID: K7Q4c1qnTrm1q7qySC9b1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15489548"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:33:20 -0800
Date: Thu, 10 Dec 2026 16:33:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Adi =?utf-8?B?S2FkdcWhacSH?= <kadusicadi1@gmail.com>
Cc: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: ad_sigma_delta: use size_add() in
 ad_sigma_delta_clear_pending_event()
Message-ID: <axq4LR9HEtUGN4-K@ashevche-desk.local>
References: <20261210133704.40399-1-kadusicadi1@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210133704.40399-1-kadusicadi1@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 02:37:03PM +0100, Adi Kadušić wrote:
> Use size_add() for the kzalloc() size so an overflow saturates to
> SIZE_MAX and the allocation fails instead of being too small.
> 
> This does not protect against a real issue. data_read_len is at most
> UINT_MAX / 8 given it is the output of BITS_TO_BYTES(), which takes an
> unsigned int as input, so the addition cannot overflow. The change
> follows the best practice of using overflow helpers when computing
> allocation sizes.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

> Link: https://lore.kernel.org/all/avIEiKfQIOkjgaal@ashevche-desk.local/

Not required for this one.

-- 
With Best Regards,
Andy Shevchenko


