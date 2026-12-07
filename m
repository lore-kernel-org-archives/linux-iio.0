Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655474;
	b=utkDQgJ9R6OBqjPis1Issgz9mWPqEGvBaIsXNlZFXNyfrOBexTm70OqR9IO0cj89XWKh
	 Ouj4ZSVwnlgZwohIaeFjCCPcQ/cce586xdWKAjz7ErEGyYH6R53UF0GynmXkAf2XhI35A
	 DOp+qm4mAinSgGiD8vpaqLt5esOsgbJHFk7e/eviKje4pHccW//RbUhqt89ZZk3DQNSx/
	 ifYEub9PqyaYFBWity4ni/o+yOeggxaUZRU8zH7UxWA2Zoc0q/l2/E1SAt/vRdwXwLacB
	 3aipBMFqZv6CnpUwAbMt1OpBUrzusui0+D2+X6tL6vvylui0+FwOdM9wDHz6l3Peb/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655474;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=m4uLZ3O8NAz7gAgSgvqNel6nrv91yxFlzFpAGXkqsdQ=;
	b=y+0HNSJdPFv6smWr/PYkeE1YhxK3wOjtZe7opRr5IUPgbR2ZuiDRtujMqoQoVnUwopYx
	 vr1nkZZzzcKnG0Zm8/TLWABRIPGhkMaCXrkr8STQfQrsxFdhrJsroujBjnwPoblDzin/O
	 SBK/V7qGZk4mJpGmYMecTGKqOlOPaXvFx9Vd4nQcqod0MLa+qhCU/LWoAtJy4IB+sAGvA
	 bW4wmxv5hylx6yhpU3e1sDfxnBoMF+CEddmht+puG+Eu9XYBVH9gMVzLcXLcjZ2jz6tUS
	 Ql83134iTiLUWqRa03fPTySpM9rX32rll+ZfxfUJf91x2VEdWvChJ4dpHl+ydbAah6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuYbnBSN;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C933C606A68C
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 14:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C933C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuYbnBSN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796655472; x=1828191472;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=m4uLZ3O8NAz7gAgSgvqNel6nrv91yxFlzFpAGXkqsdQ=;
  b=QuYbnBSNaek3bc5ztQbPzPBtPXNv0pBFvMOmGjD86oY3rFoeAJ+IsDQl
   9MXL0/WolBBdMz/ZI5r/4L64J/3ytPxLFKmJ/m0a1CCVskZAbUu4rDBKO
   IzTrgp7UbtClIn3HlTn5OlzIDS6xCWdSRLi/RA/d4rXw0HM+dHgGP/lK5
   qkTbb1Ap/P1l9/11crFvqX2hNRHZQ3gN97iOZMUGRlJYrKjjP4z1pBabd
   KIRcrNaf5czL69fVX4yuNfBeEdWL1MIrEgX3Muale8VZudkBGEIbBACtP
   1EKukp2oRz1n0jJOFIOZTOr0Ieqy+WatTmJ2d2yZ7SoF/HiyIx4DbEpza
   w==;
X-CSE-ConnectionGUID: VlbhMfYiR0+j69KSM9RtkA==
X-CSE-MsgGUID: hd/9B1eJS4mIuaSaXU9LOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5644353"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5644353"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 06:57:51 -0800
X-CSE-ConnectionGUID: AZ+p0zI6QiS0lTehjNtdVA==
X-CSE-MsgGUID: Eoxczf4mTTWbLgAgwO56IA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15243559"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 06:57:49 -0800
Date: Mon, 7 Dec 2026 16:57:47 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: MAINTAINERS: Drop redundant iio list from drivers
Message-ID: <axbJa6OSGP91KbOG@ashevche-desk.local>
References: <20261207024606.472344-2-krzysztof.kozlowski@oss.qualcomm.com>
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
In-Reply-To: <20261207024606.472344-2-krzysztof.kozlowski@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:46:06AM +0100, Krzysztof Kozlowski wrote:
> Individual driver maintainer entries (not subsystem) do not need to
> repeat the generic subsystem mailing lists in "L:", because
> get_maintainers.pl will get them from the subsystem entry. They only
> need to mention additional lists, e.g. SoC-specific ones, or list the
> IIO if it includes any file pattern not matched by IIO subsystem entry,
> like driver-specific Documentation/ABI/ files.
> 
> Having the list address listed for each driver entry is noticeable
> duplication of data without any benefits.  Better if entries contain
> only the useful part of information.  If list address is ever changed,
> then less places would need to be updated.
> 
> Change has no impact on get_maintainers.pl output when used by tools
> like b4, but when used manually the output differs a bit.
> 
> $ scripts/get_maintainer.pl -f drivers/iio/potentiometer/ad5110.c
> Before:
>   linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
>   linux-iio@vger.kernel.org (open list:AD5110 ANALOG DEVICES DIGITAL POTENTIOMETERS DR...)
> 
> After:
>   linux@analog.com (open list:ANALOG DEVICES INC IIO DRIVERS)
>   linux-iio@vger.kernel.org (open list:IIO SUBSYSTEM AND DRIVERS)

I think this is how it should have been from the start, thanks!
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


