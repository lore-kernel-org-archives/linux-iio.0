Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161156;
	b=GZm6Pl4h4b1mOqyFwj1E+3A6kHvQojqqbbyAIYtsVRKJtjIW7YgUYKMUkA+7LC+XRuXG
	 w88RUVOyAD2UhV/A2isMlqLN6cEd93vRFWhgd1fGSMwz/X5WG2VTBc5OpNMLiHw2zwZjj
	 eHBikqNY83XtWL09CD3OrFxsdx2gvY5r4Y3DHDQ6EtHekxWVn0pSa1OPxDvz9duBp1+zH
	 cOg3ndeU5bATeWGyW/zGeIooOvwlDhtmoLAUhI/6aWqU5sQeSRdb1f697a65YfhIhkq6c
	 33SyqbLsKf3APBA4Z9U8cohz8U9qIHFsZjo+m4Wsad3MZPypBdcSvjmHJiFL37NzeaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161156;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=49gX0XqfeP/moaXnlMiYpKjP1O9hgLktvHeF/fyhlUo=;
	b=DCo0+8Jt9OOWXSvAkidP45nRKzd+KTRQM2bnF3SoXWPfzx6wUHlSSJB1UtZYunvRd5KA
	 1KW3dGDRNDD6tE3lerDUuJrMzR5GNbTPY4t0No78yLd5nnMBmab/leSodLwpJJtGfde8v
	 6MRTbLDmdhnDFztDMxysNWOmYG58WIcAr6Z+3GJmtfSlN1cSs4/5hAgCQjGoLeSWnZMGE
	 +YZxIYfcIaU9meBmWUYbQRX/S6EmmKvkBf33Lng90YeuDmGnxgJv7FATd+P+nobNIMpZS
	 4FnzyK11V2zWioFq1BlA+3+OYmyC6vviKL4wvem1UqyKkyFYcnptzFewBP0y28lHmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGhb3HhB;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994C7606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 11:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGhb3HhB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797161156; x=1828697156;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YfbmIhwAEokISyQXSSidOKVSYfYchXQKGkddHpR693w=;
  b=UGhb3HhBCr7l9e7rccirGbkMVZVBsWC0dQetdIqggAiNG1yXbCHoMNOf
   GNZKZ2rsdoy4CsQ+5+eTSjreqW5BwNRObg9nHS3cVagX4UnTU1ycZbKv5
   Qd8pk75nlidOMf8wsUc0+Ui0Ou0nt+UzXufP05kMW40B7pzxkj07zwdf1
   1M2EOXygLmVcm99l9LQSNLAqudUKWA++wqOCC+jyqqI9TmpKO2HCnJa3E
   QAr4qUyEBPR9de7BsM+uRBy6t9zUGXzIQmYZz+aQHj9CkC67mLPgMHx5N
   jq4zX9XWwzfQ3S4T9uKEi0ODfh3G+TL86MgM8jRyfafw/uyvoJ6RjWVZO
   Q==;
X-CSE-ConnectionGUID: 6Dn5Ldw3SVSIgGV/WgwLyA==
X-CSE-MsgGUID: HDkb0VDhSEqWk7FOaYm3EA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="118031"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="118031"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:25:55 -0800
X-CSE-ConnectionGUID: Sdn40KnfRA+UcZn4JbHUwg==
X-CSE-MsgGUID: a/f+b+zWToeoDhyPmUDIPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16106577"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:25:46 -0800
Date: Sun, 13 Dec 2026 13:25:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Carson White <carsonwhite060@gmail.com>
Cc: peda@lysator.liu.se, jic23@kernel.org, linux-iio@vger.kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, liambeguin@gmail.com
Subject: Re: [PATCH v2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
Message-ID: <ax6ArhTYC4Wnl24j@ashevche-desk.local>
References: <CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com>
 <ax27CCBcKYm_1Sfo@ashevche-desk.local>
 <CAMrKeeEeviOawbAewT5yj=H=8xi7kXctGj3dJdw3dh3rhKx_yw@mail.gmail.com>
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
In-Reply-To: <CAMrKeeEeviOawbAewT5yj=H=8xi7kXctGj3dJdw3dh3rhKx_yw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 12:13:22PM +0900, Carson White wrote:

> > Why did you remove the invalid input?
> 
> I removed it because I'd used it as a valid representation of -1.5
> in v1. I should have kept it as a separate negative test.
> 
> I couldn't find an existing offset test for this sign combination.
> I've kept (-1, 500000) and (-1, 500000000) as the valid regression
> cases. A separate test now covers (1, -500000) in micro units and
> (1, -500000000) in nano units.
> 
> The old offset calculation treats both invalid pairs as +0.5.
> My draft returns -EINVAL for these offset reads. The scale read
> path currently treats either negative part as a negative scale,
> and I've left that path alone. Does -EINVAL for the offset read
> make sense to you?

The val > 0 && val2 < 0 cases and their interpretations should be discussed
first. I recommend you to write an email (not a patch) to start this
discussion. Describe current behaviour, problem statement and options
what to do (including doing nothing), Cc this to the IIO maintainers
and AFE stakeholders (author and active contributors).

-- 
With Best Regards,
Andy Shevchenko


