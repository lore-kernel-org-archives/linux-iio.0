Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041089;
	b=Bwq5bdmRuq88MGN5FR6B9yC37pbYcMzU53WITiHgCnZttNOTWsun7yWVZGdBYkrs6Zxg
	 ckKylwyud5EDn8QsIO7V+n/O2++IVDUmGRS11WOyDhe/6DxX/kpXJv2EupAsR7RBSTcKi
	 3k0iKZJ+ENzbFo/M8TmJf/RM1+U5ZRA1SDby6ESWhcI7C6VVIbIeRyIp/YGVaIvawFaO7
	 K7JZ0N8hPsHuPWwjLZc4HM5ylSM3EB4qsrsgfjvR/NMTQf58rpb6Vny4rnNJJMvjVfdHS
	 EF0zuWJgV7adxR6saq6kFA1iIvS+c87io5GS9bZQGcnOc9q/Uo9lyWrnMUFj1g2c6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041089;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=s6ol9yAONykN801DIllzC5TCkO2KJoYR7JhHaIv2Jtg=;
	b=juRs6qPLUeLy3038nHYeKQq1dX48UxVcPfdJ4d9xKQvHB4TBjxZ1bAEszDzFTaw8E/FS
	 bW5BFPQCGQbevXuY2A2HhDxWGaaFXLcZY7oT2qRafTvUU4Rl+LBro1LRLtZheKb+e4HIu
	 SJ18Vts3xm77/wLdDwhKVQRwGpjPknMhVkXAEKNi9KW+cq3ZQniOKbgcZeC2cuu26V9iL
	 ALAgCBgsYnlgvpAk8PGGzPFakoVEoGIjZbqV2rzHZ6wNtCTDFNLuDiBea0ekgbtJ3Utv+
	 dbGVy5wMYH5fc02j3D+/uPBXhWGyQb2tQh7AChBOzWfU2Bfs835xVw1dUlQA7tbRnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LYfo1YXE;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C944606A325
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 12:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C944606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LYfo1YXE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796041089; x=1827577089;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s6ol9yAONykN801DIllzC5TCkO2KJoYR7JhHaIv2Jtg=;
  b=LYfo1YXEhaKPIptduqpanPyr+EXFMdP1tgMs0xI7jm8JqxCTDXFDQ5kJ
   S2Jw0mAGumEOpqciK9v2AiNIX323/P3y1/tLp4BmsJxg8EDPIGxrms9t4
   UPVsTkL3teONlC6vtFc7ZF46m0Ud6tPjZgg27JNMiyrHIupN5m3LZHwNI
   7fKb/rwYWFCkJgFriaswEoMMWEhK6EaKZhTwCL6t2j45rCxi8q+2tGlkL
   GFcbooxUAf9MITzsnAxw9G/00DNN7k4PY5yBeEiw8w3R0OswAOWKwr/yl
   HrejZUbQbVLgnJ/GaDU5SHc2Xiz67ZPKsw6DTTQdrLw710B6zqX1u300d
   w==;
X-CSE-ConnectionGUID: Rk987K10R++ZeM/eCGYxqA==
X-CSE-MsgGUID: uf5DFqjGT4WI8t4innMm/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4832087"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4832087"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:18:08 -0800
X-CSE-ConnectionGUID: bkbRwWehRT2akZDtqF96sg==
X-CSE-MsgGUID: +VJbMCC0TGSKZ9JkgZJ6xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12814681"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:18:05 -0800
Date: Mon, 30 Nov 2026 14:18:03 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, bhelgaas@google.com,
	giorgitchankvetadze1997@gmail.com, o-takashi@sakamocchi.jp,
	kees+treewide@kernel.org, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 1/3] iio: adc: twl6030-gpadc: use
 devm_add_action_or_reset() to disable IRQ
Message-ID: <aw1pe6GY1OhSbOYY@ashevche-desk.local>
References: <20261130030359.2144888-1-fuwh1120@163.com>
 <20261130030359.2144888-2-fuwh1120@163.com>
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
In-Reply-To: <20261130030359.2144888-2-fuwh1120@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 11:03:57AM +0800, Wanhui Fu wrote:
> twl6030_gpadc_probe() unmasks the GPADC interrupt before completing
> the remaining hardware setup and IIO device registration. If a later
> step fails, probe returns without calling twl6030_gpadc_disable_irq(),
> which could cause unnecessary interrupts and CPU wakeups.
> 
> Register twl6030_gpadc_disable_irq() with devm_add_action_or_reset()
> after enabling the interrupt so that it is masked on subsequent
> probe failures and driver detach, before the managed IRQ is freed.
> Remove the manual call from twl6030_gpadc_remove().

> Drop the mask argument from the enable and disable helpers, since
> the mask is always TWL6030_GPADC_RT_SW1_EOC_MASK.

Maybe, but since we have no data supplied to devm_add_action_or_reset() I would
leave it and have only a single point of assignment. With this change it makes
it slightly harder to maintain. OTOH the mask is integer, it needs to be kept
somewhere, id est in struct twl6030_gpadc_data.

-- 
With Best Regards,
Andy Shevchenko


