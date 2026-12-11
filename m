Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007757;
	b=bLLt8YxgkVO7VjQZpr8Tpz9ru2ZzyPI1rWM7slR9bOD0OsStT3GUX6CH5MkKl/ZL4uku
	 9R88REaoSP654nMSuXaiUvSbezTGaKmUwDlBN3bBrmB++/RR0E60nsL9HARozl3jF2v1O
	 74PJ3RS4k3B+ZR4N1zfI8gj2wXzZqqse/VrnG+4/JoZS0k6tFJCeNI3ldvICT/JnOMHuY
	 lG1zjPxokT5kGpJ/tiMD3RtMkRM0ot7meoDbsshk90HcY6RRos6i1sigaKAEIADbeaDAi
	 d4gUvXXDAy827ALuaWvYU1jLTe8nZrU+87weF1pK2Rxh5Gyg+48uhNVFNcus5HrDd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007757;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=tUltWd054D7cRJgoKd6UzVCWN85VN90dnkLCfqBn3vw=;
	b=NA0aJYlqPDwqWY2ZHDmTZgqdzJhH8weBMoWrqhaKHqj7Ry1+cK9y+NSAzuN/xIUXBT4A
	 BmpgLdwQIZnMx8dx6rrMBOoEym4md4h7vnCn6PxWCGp3t9W9jM41ZfzdFE2VPBBjxt6dT
	 Mg3bFUYGqq+vvA+IV8Xc2N3vXU8+6W5mwXIMOP0JdbJYD4P4fWhEDPr/BoLAnD2+0X/7D
	 hf4TGyhP0rKfACxEsjpZ5iSmMZceIJDR6AJcCFrTyKbUfjOXPMtJiof37SiVtDfMHJez8
	 tHHtvHzgW7hUiFnVCcSSWxS3LEjmqAsy0PWSmrKd030/mj+Dfl7GelSApPYUhQOHMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NCXh29Y9;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347BA606A681;
	Fri, 11 Dec 2026 16:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347BA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NCXh29Y9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797007758; x=1828543758;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MoK6uwAE66gzUKur0g5eGzy7pe6gA5WTUTn7dzagAdM=;
  b=NCXh29Y9RUUQuAFbYjpGVRW14cxblornKnQsYsS2ExmGIB3U1fWUwU+r
   Hp9agiEBE2FN89nrqHmLhOSuSEP6i3HwfF0rOnNroQA3UmjGWseeaAFb1
   u1zvLk9oeibZUAU+ZYaKIgyETU4qCWBJBgzA7+kqN9C8hCtGcl5Fm0U2l
   cox+KEkEi2DMUUTbff+OVG9AxbqoOPC8rQjngu5nhbe7NnnLduGJ2mUI3
   3zrlaPzW2LdvKZvxEALGO8uIWnGWYnGNdDjaGe+PbrnCaGBb3QYoQwh0r
   5p2uyNRjwYLv0ucN59fGPddk73lZNIoUwC9QjAIkSKlb8XfhhETsajZ4+
   w==;
X-CSE-ConnectionGUID: vB2XBf3jSuCqs+wPfBjsPQ==
X-CSE-MsgGUID: dsQ99tj+SeagY4bi5KriPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="790221"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="790221"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:49:17 -0800
X-CSE-ConnectionGUID: ozmzWs+9S2WEFb/LSiWKww==
X-CSE-MsgGUID: JnEDhTfaQ+SYXvNmZjb3iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15688117"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:49:13 -0800
Date: Fri, 11 Dec 2026 18:49:09 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <axwphVelkMnQDDK5@ashevche-desk.local>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
 <axwoSf5fnPYJHDlm@ashevche-desk.local>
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
In-Reply-To: <axwoSf5fnPYJHDlm@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 06:43:53PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 04:13:19AM +0000, Akhilesh Patil wrote:

...

> > +static int acd10_get_instrument_num(struct iio_dev *indio_dev)
> > +{
> > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > +	struct device *dev = &indio_dev->dev;
> > +	int ret;
> > +
> > +	guard(mutex)(&drv_state->lock);
> > +
> > +	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_INS_NUM);
> > +	if (ret)
> > +		return ret;
> 
> > +	memcpy(drv_state->inst_num, &drv_state->buf[ACD10_FRAME_DATA_START_IDX], 10);
> > +	drv_state->inst_num[10] = '\0';
> > +
> > +	dev_dbg(dev, "Instrument number: %s\n", drv_state->inst_num);
> 
> As Jonathan already pointed out, use %.10s.
> 
> > +	return 0;
> > +}

Ah, now I see what you have done with that. Why not use the same buf size as 10
and use actually sizeof() instead of all these 10:s here and there?

So, it will be "%.*s", (int)sizeof(...), inst_num. You don't need to consider
it as a NUL-terminated string at all.

-- 
With Best Regards,
Andy Shevchenko


