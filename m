Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173243;
	b=nicgZd8Jxc3ElKb+3EwJeONIg3j3Uu29b7Ft7HFRb05Y+chsfHAvE8HIWS5lPNN3qsl3
	 TJRvJqiBFMgzJuBYmWTRBuflZjJr8aiozYebf95aKDqMJLWTT6nbMKE4En6J/pzfXQJNo
	 t++OTW2RTL2ONWatHU4eFXbCewPYUyDoeFRwjUYuE3VNfZo+69uQTif9oEJcmhdy5kp1e
	 jOaKV6r0Qz2KnJjPjZKGoQ9ZVSJdbR/dcNHYPYxEdRxI502NsEy3owgDqLJlpFfs2WzIm
	 zIL2Tsf+h9aqo4Xgi3lWxAfq2zpABJ0bXNw5UpkoFc1dW1sNguUBa1MFX0y+jNDGbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173243;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=eBA2U3V0ji3ilklVCEeSZXjSPUrfFSOzQEyiVAhC3Fg=;
	b=g4OvLCrNiWO183L0PiJI5HDdm7vZn4i9n8+UUJDSwAMoW/gDM5n0eMs2mvztnC9Nbl3S
	 FwlZkkou2dYyRfebGU8xYkXTkcJ2fdmLsYwlJe2O0Vd+ARVXt0bffZ9+O3URbuYU1h17/
	 bt03wPwi933ZFDc1ViCNyqwYIbNMZBDaaxhHR+5JMxjAhREzQGKxXKnDTW2Vg0HZ020kR
	 Prs3d2rWPVzoBBDwSpUhLJDcsuJl3RnndD/U1aSdVJBYIxyg2scYIn80vtv9aSwRTRrLN
	 pf/p9QxjjDBT+hXColeK2wojKb0+DbtsdYhsskovRn7h6veyn7epLmqGTEpQAQJ9okg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h0PomJVq;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A9C606A329;
	Sun, 13 Dec 2026 14:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A9C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h0PomJVq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797173243; x=1828709243;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eBA2U3V0ji3ilklVCEeSZXjSPUrfFSOzQEyiVAhC3Fg=;
  b=h0PomJVqH/s4Tme7NHHbmO6BpTAbPWg2tTuZzldA2c0aQFrkNv9Cdj6G
   uFhEfnu8s39kmn/O9C3/5aXy0RpRyaWwnflIqit+mcIVh9O7CdJvqwkLE
   JEAmkIbfeU0Zu3M5PCwJGoqk9jZRo/v7vP12GvU6RMIPvnNnDFLiPO/JV
   KFCTcXLiuOee5iOzfNTZ2p9C4V/h6zZuOW5BwDpdkNrok+PeIqR2xrCWL
   k3ESV4wO9+iJ+akSJxif79LUMheJXMY/GbEtMGsX9RPCqr8wZiW20myB0
   cMYAyi5kjuSVXIq41s47Dn+COrr428q7wrdPJoHu7rkTIqpMnihWJgl9+
   w==;
X-CSE-ConnectionGUID: EghiEGJDRCSIOAVsj4t5qg==
X-CSE-MsgGUID: 1LSpxnYZS86NoVV46OtZ2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6122639"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6122639"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:47:22 -0800
X-CSE-ConnectionGUID: YkOTMp+5QP2VsSGZqKQYwg==
X-CSE-MsgGUID: ESBdgZAhR6CferrwFFTQqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16276560"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:47:20 -0800
Date: Sun, 13 Dec 2026 16:47:18 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	petre.rodan@subdimension.ro, stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data
 fails
Message-ID: <ax6v9o5r07vpwgLa@ashevche-desk.local>
References: <20261213104937.232440-1-vineet789thakran@gmail.com>
 <ax6EIT5BAMpcIOEl@ashevche-desk.local>
 <20261213121926.420249-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261213121926.420249-1-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 12:19:26PM +0000, Vineet Thakran wrote:
> On Sun, Dec 13, 2026 at 11:40:17AM +0000, Andy Shevchenko wrote:
> > > Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
> >
> > Are you sure? Which HW did you test this on?
> 
> I don't have BMA220 hardware. The patch is compile-tested only, as
> the notes below the --- say.
> 
> I chose the Fixes tag from the diff of 5c27f1332282. Before that
> commit, a failed read jumped to a label in front of
> iio_trigger_notify_done():
> 
> 	if (ret < 0)
> 		goto err;
> 
> 	iio_push_to_buffers_with_ts(...);
> err:
> 	mutex_unlock(&data->lock);
> 	iio_trigger_notify_done(indio_dev->trig);
> 
> 	return IRQ_HANDLED;
> 
> The conversion replaced the goto with "return IRQ_NONE", which skips
> iio_trigger_notify_done().

Yes, and why do you think it's a wrong behaviour?
(Note, I do not know the right answer to this Q.)

> > >     This is the same bug as the vl6180 one fixed in
> > >     https://lore.kernel.org/linux-iio/20261129-messing-fixes3323-v1-3-f01aa73aa628@oss.qualcomm.com/
> >
> > Really?! I see the crucial difference.
> 
> vl6180 returned IRQ_HANDLED on that path, while bma220 returns
> IRQ_NONE. If that is the difference you mean, as far as I can see the
> return value does not change the trigger state: only
> iio_trigger_notify_done() decrements use_count, and
> iio_trigger_poll_nested() does nothing while use_count is non-zero. So
> I expect capture to stop in both cases. I may be missing something,
> though. Could you tell me which difference you mean?

Yes, the difference is in the returned code. And this has to be investigated
using the IIO core behaviour and HW behaviour in this case.

-- 
With Best Regards,
Andy Shevchenko


