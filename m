Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659120;
	b=kLf62583zqqRgb6iTazscsUfoiwDZRWwZM2aKAY9V+9gzq4aqnxbMCmZQT7d60VrygSZ
	 2tw1NxvBmJc5+9jnbewqgrqQYm1ZDEC0RPuDJCgU8x7fHD3PZ5kc28Rfcn4WV8yEvKivB
	 94ZJTHknPkI20pjct4Uic6+Uer0M00d3cpzeZKO/mcE/i5v+52+5LpovsMjqMiGLSN/h8
	 x5gQ9ItmXw5IFkEAKejVSPtdZ9eg7E1YVmF7/xP6oqtEgiJ8cW7G/Ei6krMEV2u3oR+ac
	 k13UIaC4oXeLcTSBCbXzkm9VDOW27V04rz3kHpIiomOQGLiS4A/IPGF0ymTxKpU/grg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659120;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=HuLCUa5BR7+TBlsjTeebnHlwNwKcD1IClmdtYgG3FK0=;
	b=LF5WqWkKjOaQ7OIWjUF9xSegofWk+Y58iRMxS1o3sbnNsU/EByyeXjof8s/U9oi51oJQ
	 IWSoDjjpZZxbjDPZeU5ZcxQbVFy/i5cgYZlglu31fMk0ixPAxBF+G6Mndwlue2/agGXbq
	 SdTSTbvohIGOMcCNbmo1KnstCtgbi21PEzZcCzQ8kJIuOjgkrLx66F+RwzxUOiM/gXo1g
	 lJqL5ZJc18vR/mGBgvmHNIxyjqnFepyCzq1VV0TllGe8ietzHcbvwvyg3jEhuIkJ0DywN
	 4qeas61P/9KdjPy5PFSszgANX5k+GmoLlWijPoYgY73UrwsC7rU8hGnzOdPgpf0Mh2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WQAmuPKl;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A91D606A321
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A91D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WQAmuPKl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796659121; x=1828195121;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HuLCUa5BR7+TBlsjTeebnHlwNwKcD1IClmdtYgG3FK0=;
  b=WQAmuPKlAVmOL6QGCyvmd1+VQVxJ7evh11GXYYDmbzqdEASaUdbU3rWo
   adRByUu7xEausWGzBOW9jdL8Ck0r8iCrroUG0sHOhMXzlwXSJCboMY2Mt
   t6S436pD5Zuj+djSTmRyTtKn6Bn/FX9N5D+AXLhwM5XHMIyiQ2y/8pDIK
   8e88vL/Z+JpV2J2Wj289DEuLnSJ/2OFk7cPpheVNvnyQGgidN1OdZBPV4
   Pb23GiAUivdtc/DSDbgjnf2xOD89afKKz+1aa6zsjD+x/GGWJZAhXuzCT
   0lyf/BTbtDywF2pyyheGwa5DbRjgh20CqjAm8QQM9RIlm6dBDX4GZTNKp
   g==;
X-CSE-ConnectionGUID: wr0BZkbpRI+NeeOykq8S1w==
X-CSE-MsgGUID: h7j858J1QzOLxQmN3pNaTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5593008"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5593008"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:58:40 -0800
X-CSE-ConnectionGUID: tXELweRqRImQpK+03V5/yg==
X-CSE-MsgGUID: nmmrHAjfQuyAnfIOpdv0XA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14867925"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:58:38 -0800
Date: Mon, 7 Dec 2026 17:58:35 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: jic23@kernel.org, linux-iio@vger.kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, Michael.Hennerich@analog.com, andy@kernel.org,
	joshua.crofts1@gmail.com
Subject: Re: [PATCH 2/2] iio: temperature: max30210: use guard() in
 buffer_predisable()
Message-ID: <axbXq10Mf_Y6dc8u@ashevche-desk.local>
References: <20261207072449.840-1-johnerasmusmari.geronimo@analog.com>
 <20261207072449.840-2-johnerasmusmari.geronimo@analog.com>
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
In-Reply-To: <20261207072449.840-2-johnerasmusmari.geronimo@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:24:49PM +0800, John Erasmus Mari Geronimo wrote:
> The mutex is held until the end of the function anyway, so use
> guard() instead of scoped_guard().

guard()() as it's a very special case (it mimics C++ operator thingy).

...

>  	synchronize_irq(st->irq);
>  
> -	scoped_guard(mutex, &st->lock)
> -		err = max30210_autoconv_put(st);

> +	guard(mutex)(&st->lock);

+ Blank line.

> +	err = max30210_autoconv_put(st);
>  
>  	return ret ?: err;

...

TBH, I don't see a value in this change. Yes, it's true what the commit message
says, but how does it affect the code? Why this change in the first place?

-- 
With Best Regards,
Andy Shevchenko


