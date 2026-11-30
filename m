Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057760;
	b=v251YOkDNEYn78A7IQ74Jz6PfWxvdntXRsncie1ZwqxKv97H8jKqWJljDWjn2oo9TIQ3
	 yQQb4SWBpl1p6zK5dGkkZ0uwsATKWbA/8K/d1pwMqQPXHQ28s8ilfuf0gtDCDo8YNWrbt
	 OXGf7KIaoB5rDa4fvzj0DykWedvCE4L4A/7G9fpBKkRT0dbmCQOfsJnla7Fa3ztXpPCs3
	 Mq5ZeCxoxaxOgsmKD6bwvO+47Xa0Ak8AeSEmXT/1YGiG4iMEkqdewBtDnqP6Q2HfSzbA+
	 JG8EobIYuiYbVh5KybxxbTvQmGfuSxWBA8k9cNBqco1MJu59Jdxgw+BR7E8ZZJeHUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057760;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=1tN8SqDtM6sEfD9fPZb6VpdtUS3cdCTwGD6DoyTMhyo=;
	b=Z/vqlw4dRa6wNcDfvVMj7q2UMGb+5kooNQlPkixVQjZW7Nmyw+QffBnExwjD+ZWho4J/
	 LlexrpQbwWKrC720StG9F/xwj0tniJy82N2OsDBX+ePOn0HTBFAPewA+Egu5IP1+L9yhQ
	 f6UlgSxBObLbIZF8zps6TRlGyvKPgmDYuqqbDrGIGj22xni6z1IxwxLfpM5gHQo79HjtA
	 eO9R//w5ogyLjAM35LL/wAblLxh008euHj9ZO6g+BXWrmvCkQTunT8mvICK4YpJO7j4jD
	 Rm2PKU4NDIzp9n8SSbTWhWVIcU6hmnkZRfwmlG6yr8jME4mk4CJDjQFDV7cCr+erqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ISEkjX0N;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD84606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 16:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD84606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ISEkjX0N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796057760; x=1827593760;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1tN8SqDtM6sEfD9fPZb6VpdtUS3cdCTwGD6DoyTMhyo=;
  b=ISEkjX0N1HHmIE344063tlCf1q9KQulhNuxnCv6BDiC2n1mhl/iSPdvF
   xT6Kyst510F+KNJ0C2J7dwYQ95SwiCUT+sRBzfe/erdi9058ksjd9ACaP
   tOOhyU9z1bBe6UtNFlR55xcwxkpqassOg8IleM5Q3+Xg4T7KUdpnsF323
   37xuBcRjeJTkrp6Cuuwqul/RNqXFkVJe2y+zTyMbVqL2PONbNFvuE9VUs
   UPIAAg+TUgKrvvnWy2g0KFWBrxsHqPJpDw1bi8y/zVa+1VqC2s7ejn2O7
   03NpTV48N7Ag73IWE80Ax379bqado6Izx86WnG6LLa8Y/tgWz0wmh3TAK
   g==;
X-CSE-ConnectionGUID: c52lGkpNTG+pgl+sJF9a7w==
X-CSE-MsgGUID: Hye0Y272S3+UgkCymuemNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4742976"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4742976"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:55:56 -0800
X-CSE-ConnectionGUID: nMwGfFM2Rm+1ypt4Bb0lUA==
X-CSE-MsgGUID: wTG6JbWBRTqEAbAtCRrrXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13117640"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:55:55 -0800
Date: Mon, 30 Nov 2026 18:55:52 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v1 1/1] iio: common: ssp_sensors: Use __packed instead of
 __packed__
Message-ID: <aw2qmGokNbXJQ7ct@ashevche-desk.local>
References: <20261127115852.1720736-1-andriy.shevchenko@linux.intel.com>
 <20261127232615.72a35573@jic23-hlaptop>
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
In-Reply-To: <20261127232615.72a35573@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Nov 27, 2026 at 11:26:15PM +0000, Jonathan Cameron wrote:
> On Fri, 27 Nov 2026 12:58:52 +0100
> Andy Shevchenko <andriy.shevchenko@linux.intel.com> wrote:
> 
> > Sparse can't recognise __packed__ attribute:
> > 
> >   .../ssp_sensors/ssp_dev.c:30:3: warning: symbol '__packed__' was not declared. Should it be static?
> > 
> > Use __packed instead of __packed__ to make sparse happy
> > 
> > Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> https://sashiko.dev/#/patchset/20261127115852.1720736-1-andriy.shevchenko%40linux.intel.com
> 
> I'd been meaning to look into this warning. Seems rather nastier than
> simply confusing sparse.
> 
> Is sashiko right?

Ha, Sashiko is semi-right, this is a regression that my patch actually fixes!
I will send a v2 with an amended commit message and necessary tags.

-- 
With Best Regards,
Andy Shevchenko


