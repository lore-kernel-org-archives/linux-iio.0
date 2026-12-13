Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162022;
	b=wsSp9UepxiOO8keh4k+dSmnDZmCdgsPMOaOcWuQx4W6/UoWzgZHBHxSL35QpP7u6v5/p
	 oQaImDYaftBaVccJNPvBJy1mP6gcR0LOP9A2Zvz+29SjyoAHrkqxIUa94HQM4VyhHta5k
	 bCciJy4/RizDMldlCuoCUpnR61qVZT4hpW+OptevYdiNORj80IBpYMSwMRUyxZ3RB1pPO
	 AllJt3/WCz1XJ9WhfWVUJqyCkBGpT4I9MvGQO1CropS0a1TthsTsT75OYI9RuwNHxEdcB
	 Q5JCLtwUuQ/B1MH8bkhJoz53SMfmlrloSAkGtYp9eFLH4cX1Buzqb7zXdptdiKb8XGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162022;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=VfcFlG3I5VG9XWDkCRCB2Drgyx3lmGyGe7RxI9ysqHw=;
	b=18Ipa2EU9aNHXbYooIltSk8Asy2J+jG+N6OGsUKUyYWKxhOxyK9Lsn67aMCSEcF0cy19
	 9N+21pdd7+f8a4EQYB2L0mdYRvYZGkSk0YMy5OgDoiszNJBC3NVS79qd5kNMEnQC3w16n
	 YD6/qkpsyoXsYn8E4pAMhghIYg+EucThP4Gp7cPC06w4TqQ4lcCjLE+XEHtGxh/9owJW3
	 VrfiT0bK0MQKG+EPGJPMzKatofqHJotyoA3tIJkkSqiF9DO+SM/X4vb0OJggM768QhbU3
	 mtJfRv+LNTYvJXFGJ8A+hPD6IHfAt8+hydqAVDUcDnffisXR4HHLqXUpQu0+FoZFfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CewjnbD5;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EC1606A31D;
	Sun, 13 Dec 2026 11:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CewjnbD5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797162022; x=1828698022;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VfcFlG3I5VG9XWDkCRCB2Drgyx3lmGyGe7RxI9ysqHw=;
  b=CewjnbD5QebGDzgHEv41TFiRRhVRaPKHbcTmwzWKRwfIjxdqPkGyVy+T
   IrjC5o4BU8h78lFP1Wu4lHSbbwwo9dtVk5Fthtq3zf3V6u7RRX5HRK67X
   X/bNG1530qdwD1aZcQN+UPhRUj0nH5qhiLaq120CKqNaS6vLBcihYzW1a
   eHuXeDTqsMIPt7qy31zOyOvSFoacn/UO+M1Iyp2SmCcgPDuJgHHCMocyX
   hKv9aaDf5U3wNh5TiJ+p0l3kJiMnzNjNl9We1zGAiMC98SpjbtKG5PxSU
   +ipIJGqgO/7aGqR/fmKWBxNlE9HfzHOaM4L+/+QPCB6O8IGt+zquhe5kC
   g==;
X-CSE-ConnectionGUID: e6QsKfCwRlih5c46vJPauw==
X-CSE-MsgGUID: k2K/pOXRRMOm1HL8LMqErA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6100335"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6100335"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:40:21 -0800
X-CSE-ConnectionGUID: G0xE9ZAfQs60r/vTtv+OIg==
X-CSE-MsgGUID: UdxiPzN/TAmc6iJZlPO7FA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16814465"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:40:19 -0800
Date: Sun, 13 Dec 2026 13:40:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	petre.rodan@subdimension.ro, stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data
 fails
Message-ID: <ax6EIT5BAMpcIOEl@ashevche-desk.local>
References: <20261213104937.232440-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261213104937.232440-1-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 10:49:37AM +0000, Vineet Thakran wrote:
> If regmap_bulk_read() fails, bma220_trigger_handler() returns IRQ_NONE
> without calling iio_trigger_notify_done(). The trigger's use_count then
> never drops back to zero, so iio_trigger_poll() and
> iio_trigger_poll_nested() ignore every later trigger event, and buffered
> capture stops after a single failed bus read.
> 
> Skip pushing the sample on error, but still notify the trigger and
> return IRQ_HANDLED, as the handler did before the conversion to regmap.

> Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")

Are you sure? Which HW did you test this on?

> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
> 
> Notes:
>     This is the same bug as the vl6180 one fixed in
>     https://lore.kernel.org/linux-iio/20261129-messing-fixes3323-v1-3-f01aa73aa628@oss.qualcomm.com/

Really?! I see the crucial difference.

>     Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
>     BMA220 hardware.

-- 
With Best Regards,
Andy Shevchenko


