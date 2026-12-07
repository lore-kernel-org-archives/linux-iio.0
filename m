Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646340;
	b=l6MSDJmP27pPXn3wr5Z1ABwcqWJRrRgzwLdoIyBkBuKisNT+BbB0gOygaWBcb7Awgn96
	 Jlswjqr6UUQybzzkIWkT5vtHu8WW43vSWN4je5EvI0g2KEEAA2XIRZQROl/UFlEpBZuOM
	 pCvE1M90mKrVm23ZeIHPR8zVrNqLu9QuUn/M7iwjZ60uVVcrdMTroXdwIY1u9qNoWbAj2
	 Db6nniYmZVnnvnvMVZE5jTugDGsJpP4S4hJm4skK3NYveDp2wNejJ83E3BIZsHNg5YBQp
	 pz979XJ9+TJq+3P8p4ce0UnXqXjPoW3vKEI1ZZpz6GK7Mi7ITeFMZdvaatfIFumCFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646340;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=6jP5q7yUHdsJmxITnETppBuDmwsWpoWUwfZSiUV3CZQ=;
	b=Exi3rd47BwScBN3RMgW6+gMW5MdcgLexlUNoIP6DDuGMJTQu46ew2aYhy0LI7cMbbLuj
	 H56Clbf6GZilSJzPS+jDgYi+zxtcVM4VPqAZzFeyk5g++Ds/BfYecHL2o61W6QwKxPg8o
	 Xcxvz1oDb1VMUJ4Fv7x12Vbd6LrKfHuQUYI7Thm9zaGXqNGoCQszr7AlEkrhqcDRgb/XF
	 60IMnE/rF3gZ0UGa6qkS4FBCj+7249S24RhtwIj2G/Lbfi4WXwSJ2th9vDSnSqN93cWmM
	 TrJ7wfKvHTkOWtWO+JhJyuVxz4Y8i8FtKlRjeSjPBZyri9SIeIQj96FWBIntLTyWZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DvrbALse;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5FC606A31D;
	Mon,  7 Dec 2026 12:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF5FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DvrbALse
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796646339; x=1828182339;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6jP5q7yUHdsJmxITnETppBuDmwsWpoWUwfZSiUV3CZQ=;
  b=DvrbALselCNbYe57F3xve7acv3qgQ9PCg97/dohivbjTMqhdmITP/y9F
   BUqNDT52mRniHDt8gQYPa7vcBnRabiyyL0hZ1H8/BSlkk2aoT5hfu3HBI
   MiySg1MwyIm+9y/stOJtgDmUS61u/NeVO/WfQGQfq3Y6zlneVZX8JrZPw
   W1/xZ21ET0Xs8cMJiFwt1SB3qq0/vrzzkPzqO42UAkSpGBMXkdRKqrp2w
   i6AEcZr5iVICuoKjTbSkqqaDZjVoyaSXNWo3xL5IO4MudjqW/4we6yVTW
   XqtcFRNj2lvdvTi5opSk++EfiFWPqDvJSGPzUmmixCq4k9K3smPPmcVbW
   w==;
X-CSE-ConnectionGUID: OcHe4E5wTR2UDrLOgmg3eA==
X-CSE-MsgGUID: 5iME/v4RRdeSpylnZ7/Bcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5566648"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5566648"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:25:39 -0800
X-CSE-ConnectionGUID: QpAwKJcTSuWjNIVlthKncw==
X-CSE-MsgGUID: EEK5a5GAQ2C8L4xyCUEfwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="6153046"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:25:35 -0800
Date: Mon, 7 Dec 2026 14:25:33 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Vineet Thakran <vineet789thakran@gmail.com>, linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] iio: light: cm3232: reject invalid calibscale
 values
Message-ID: <axalvePVVWONV-SM@ashevche-desk.local>
References: <20261205095909.47225-1-vineet789thakran@gmail.com>
 <20261205095909.47225-4-vineet789thakran@gmail.com>
 <20261206214141.0b4d6361@jic23-hlaptop>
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
In-Reply-To: <20261206214141.0b4d6361@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 09:41:41PM +0000, Jonathan Cameron wrote:
> On Sat,  5 Dec 2026 09:59:09 +0000
> Vineet Thakran <vineet789thakran@gmail.com> wrote:

...

> >  	case IIO_CHAN_INFO_CALIBSCALE:
> > +		if (val < 0 || val == 0 || val2 > 0)
> See v1 discussion.  val2 != 0

Yep, sorry for given a wrong suggestion. I noticed it later on, but the volume
of patches so huge that I forgot almost immediately where it was (and mails
were gone in my mailbox anyway).

> > +			return -ERANGE;

-- 
With Best Regards,
Andy Shevchenko


