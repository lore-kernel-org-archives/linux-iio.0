Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663784;
	b=Q1CF6ZP5U4ecvmqwQRPwXd2M9vc8OIPkgigaMZswvoLe2jEoit8e+FHYX3ERdCu1wJfS
	 JTUkOqqPmgf7AXKqROoQ2qxYWILq9HSdy7jiJQglMmKJK9UKn8fkfFr6lrIYUVgkGT41B
	 XQmZ7ergYrXCq1MnsDcRjURliIOUNNNw4tE5ThgdNdo/JSecDtiBsK1aHjmCODUQ/3zNY
	 EpKrF0AvDgzjynWZ3A6ZKtz3WWE27l2wIHFDlp2HrKlWMW1468GS1/YZU3toC59PhisdB
	 hocFPvGdqMxZ4mK4ncNiQe/x5SS6LQ4uE/m16RW5oChjmTi5OFE+unyg5bTxl0qL5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=e9n12ZOoDjE8QuI6UQjgegZp9XzPN/6+yS9EjjSeApI=;
	b=F23Yvn9BPSlAz/b8UiNjowLHt+eLLr3wRovm702Wn7WgkZtDtOC/8U0idgSoclk3gQtZ
	 +fPcIr5OniFuRjTWKXl5s/+H1AvcsHixpByRnEDVaqOZKZRIUDDfC196kpHsawTq3Wfln
	 x5X3EbBtwCPs4qPSFC0plT4sZw+eysGh6Lvb72ECByP5pES/QWzwSBNKLkxgVrbMqvJgZ
	 HUuyEYupcCslmEABQZ3s5XIXIuByuFor33nT0UUQKhh1lEK1Tgjz8jts/fZL/AR08ZBa0
	 zlke2Ee+NWnqABLCj2dbRBW9Av8jTI0K3VOoM1A5OD+EiAcZtbi8C7UHeYqgAdhmbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DKs2mgfM;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E09D606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 17:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E09D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DKs2mgfM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796663784; x=1828199784;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=e9n12ZOoDjE8QuI6UQjgegZp9XzPN/6+yS9EjjSeApI=;
  b=DKs2mgfMb6HpHH4bD0ICfKEdlsmlGDWNE0sWgQW7PPzOsnxfIgEQ7qOs
   OZHStE6ppaN7m0paxwb2wYdLlJyqtd8aptT5FpkfAvSKMSRt1BKJCPq3R
   YVebBvAFoYg2Mwy1PinpJSfHInh0j/Ceplckd7oN29QjAsUygqqf3bC49
   NdSWg2gn88Bd4SdiFV8gWRoaAXsC4f79lmmzA+2+uClhibED2sSIRb+Ru
   EbtWZ6fS7uvpSlbFBzMJgi8CLPjdnSTh/5Tmh3JJIUVahM+wT1JP6cUZP
   GlBeYdcJlx9G8FYQnpDnWetXvm3wNXkGDvdq0RqLXXtsAsA9IjN7kSfgr
   w==;
X-CSE-ConnectionGUID: XdsMDRUCRZqf9q8Cu9cnDg==
X-CSE-MsgGUID: AABOh+v0R6O7MDXy3f4PeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5630958"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5630958"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 09:16:23 -0800
X-CSE-ConnectionGUID: ZMibFC7vRL+yQYhY3I3P0g==
X-CSE-MsgGUID: ee+CCTx1RR6rJDpc+Piy9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16748015"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 09:16:20 -0800
Date: Mon, 7 Dec 2026 19:16:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: hexin@hexin.host, linux-iio@vger.kernel.org,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com
Subject: Re: [PATCH v2 16/18] iio: accel: mxc6255: support mount matrix
Message-ID: <axbp4a6CEBeAUFPk@ashevche-desk.local>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
 <20261130-work-v2-16-9eccecc71702@hexin.host>
 <aw6hoAxd_hoYULZJ@ashevche-desk.local>
 <20261205004836.6dc38fa0@jic23-hlaptop>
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
In-Reply-To: <20261205004836.6dc38fa0@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 12:48:36AM +0000, Jonathan Cameron wrote:
> On Tue, 1 Dec 2026 12:29:52 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > On Mon, Nov 30, 2026 at 02:29:45PM +0800, He Xin via B4 Relay wrote:
> > > 
> > > The driver ignores the mount matrix described by the firmware (ACPI
> > > _DSD "mount-matrix" or the devicetree property), so the orientation
> > > reported to userspace is wrong whenever the sensor is not mounted
> > > axis-aligned with the display.
> > > 
> > > Read the mount matrix at probe time and expose it through
> > > IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.  

...

> > >  struct mxc6255_data {
> > >  	struct i2c_client *client;
> > >  	struct regmap *regmap;
> > > +	struct iio_mount_matrix orientation;  
> > 
> > Looking at number of patches doing the same, the proper location for this most
> > likely is IIO opaque structure with the parser filling it and IIO core handle
> > without exposing to each user that needs it.
> > 
> > TL;DR: I don't like the idea of duplication.
> > Jonathan, what's your view on this?
> 
> I'd like to see what that looks like.  I replied to another thread
> on this earlier. If we think the ACPI interfaces are reliable enough
> and can pull those in as well, 'maybe'.  One big complexity is the
> 'shared_by' that varies a lot across drivers. Perhaps more than it
> needs to. Given that the ABI usage is probably correct (if inconsistent)
> for all the options we need a way to carry that over to any core helper
> and we need a way to tell it what device to look at for the firmware.
> 
> So it might end up being something like
> 
> iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev);
> that would grab the mount matrix, stash it in iio_opaque.
> 
> Then a magic bit in iio_info_mask_* that is handled different from the others
> so that we keep the channel association and 'shared_by' that ext_info is giving us.
> You'd need to add something in iio_device_add_info_mask_type() I think.
> 
> Hence I'm not sure this won't end up uglier than the current repetition with
> the heavy lifting already being done by core helpers, the drivers are just
> stitching that together.
> 
> So it's one of those 'show me the code' situations.  If anyone is
> looking at this, base it on my testing tree as Rodrigo just rewrote
> how we handle the attributes (I picked that up earlier today)

For the record, the Jonathan's answer to the same topic in another thread:
https://lore.kernel.org/r/20261204230212.1bce17ab@jic23-hlaptop

-- 
With Best Regards,
Andy Shevchenko


