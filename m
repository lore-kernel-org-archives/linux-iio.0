Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658636;
	b=DlLj22m9K9oknxZV0boUHO/5JNwSXtr4LAVMWfqbD1ay//TLyH0arh+jXfJkVavGYdRg
	 f98CZZa+N3bSjwbCRITkoUZKRJxsgsIV0ozhGSM7Ja1w8PwT0hjaVmc1UXbFjRmKdXgNy
	 e3j+QTKfJjZvLkxHr0DuZU/XoUgV0YYFSAqhqXPfol7gOjiYQLugGEKa8HwcxpYbrYYp8
	 nDmiP/VS02KlubO/E/mjZ61OeG+XGzGVWuz01hXkZAdwsLRW+SvGeP38p1NPuefFixbIc
	 lOwncjWoktpJFD9Qu43xDRUzVN6MufW1S95EBXtv/Jt1UCdZNmbQtxHh9Tx/ejKmaqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658636;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Stzcwbkf5bmO0+KNlpvdgB5/p4n7+04GeeUHcYBrOuk=;
	b=GWE0HAnTQNfiuHbP9KPzMufsBlHQ1wgyi62at7GV7yL1OYJuzDMcVf3zXl6OIfeEcLZP
	 OUAae+v0jqcOLz+xrkSD/fDydsRDG4b1AyYCQ9+nBkVl1YXK5sXei+vkFlW/Bwd9XGLA/
	 OtYoC1v4t3Citx18vqoZ4lBuwnm/ySmu711qHb7XB8byvSRbCDEO6T5Dx/5T2PwnM7WtZ
	 BBMguj9v1TZF5qaO3nIhIPrXEa9Y1bDnx1PNBstI0CNpsS0wUN+R7vltpw4BxsughN7b/
	 YrMmD9Oea5B2ZK8VccfEOGJjizgLlV9M+fW3daaBwNfQjicfIXVe1KDbG+BnLWgUnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="LXHLyP+/";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAC3606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LXHLyP+/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798658635; x=1830194635;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Stzcwbkf5bmO0+KNlpvdgB5/p4n7+04GeeUHcYBrOuk=;
  b=LXHLyP+/gei3srU+DsPOTrddDG1gbuQ7QEloFRkXXniTZjDrL8ASkTsw
   3Sa23zg+qHrxTzYtd0MpKsZHfadNis5H/ri9TpjiztDJTcVRpaynCfErm
   cdocj/m8wYkxHXVeYQLuMoVSswx1ufcuCOjCmj7Cj+8Fsjoh3xYxFVeCn
   lZF8mB7Ex5NBokdag+ngsvsGGKHdcK4HEXCyA/nfGWIBrQeEgdrGDWyMn
   xy+cs3CShpOOZ+QCJnmiptsubHL6gKzh+smf/lbzWNC/TTQNE4FHdfqaY
   E13cKW4RtVmRbCB7katiGGhhTcXejjn/tf7Kmy+nKW1ItrA38VU4k571w
   Q==;
X-CSE-ConnectionGUID: bobtN/NAQveFcnAEC+ufKA==
X-CSE-MsgGUID: 1d/QoBydSkmwb1bfnFU7qQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7597776"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7597776"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:23:54 -0800
X-CSE-ConnectionGUID: japJC81YSkWvrx9Ev+VAfQ==
X-CSE-MsgGUID: PGzv7K1KScer3TP/nxzTNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21048932"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:23:52 -0800
Date: Wed, 30 Dec 2026 21:23:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: weidongw@illinois.edu, Crt Mori <cmo@melexis.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 1/2] iio: temperature: mlx90632: Reject zero emissivity
Message-ID: <azVaRhG2huDA4how@ashevche-desk.local>
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
 <20261221-kbug-l2491-v3-1-b059ea89621c@illinois.edu>
 <ayqa8CvXqEIDRbc4@ashevche-desk.local>
 <20261229142052.643b0b8b@jic23-hlaptop>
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
In-Reply-To: <20261229142052.643b0b8b@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 02:20:52PM +0000, Jonathan Cameron wrote:
> On Tue, 22 Dec 2026 17:44:48 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > On Mon, Dec 21, 2026 at 04:42:49PM -0600, Weidong Wang via B4 Relay wrote:

...

> > > +		/* Accept only positive values */
> > > +		if (val < 0 || val2 < 0)
> > >  			return -EINVAL;
> > > +
> > > +		/* Confirm we are within 0.001 and 1.0 */
> > > +		if (val > 1 || (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
> > 
> > Now you can use just 'val2 > 0' instead of 'val2 != 0'. It makes line shorter
> > by one character.
> 
> True the effect is the same but I think it looses the association with
> the comment if we do that as this is checking if the value is exactly 1.0

Hmm... The first condition is for > 1, so changing to > will use same approach.
But, as you like!

> So I'd prefer to keep it as it stands.

OK.

> > > +			return -ERANGE;  

-- 
With Best Regards,
Andy Shevchenko


