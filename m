Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035246;
	b=ii1kUPeR+ysN/DhhQaA0o01OrNPhD9N53Ii8yMeMCBT7InfIFHzpXr8tqozngbxlwYEm
	 3UrJVnS56pXFoch0Dd0Z+FnkVxQemYM44J+ENcg+5UxFO7+v+3381bcV/Y25VHYuIojb3
	 8bPUIZ2pGzwFfxlADkHUVRtnlC3y3T0AbmFh2n3mAuWokaBTeltb+BO5zBFKwK/ss51w0
	 +tvf29J2YAq6FrnU9CEcqk/MeomYi13y4hAnzZdKlKRUtNqAy4gvTGpiRCqQg1j5Xb0QC
	 DbyvR6Ki3afEsg8JBxGU6Li3H9ozkz4MvrHFx8B4Bqx+/Nh/3YaBe1V8YYuuP0jTsOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035246;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=wNSzvz6ZKrV21OvgbdaBegOJ7nBw9cNaChL8v1cp7Rs=;
	b=b23AyxqiyP/R6kdCJj1AXQBROFiQRDdvl1snDztNpE6wcJmgRuq7ufk6QPVC/LCmljgt
	 qteNYd4cPWu+zoyr/9NUS8SVm49DZyyRejM/4ZvigntVPywXwZoT8HuR1qbyg2p/H/mFs
	 5XlueOaqcQsd8FgvrjpKkMxNvT2Dj3WiUA7C/W+YLSVd1dhaC8F55CVr0YcGekccGYaS1
	 ApZbWyw0lA7/gjd8lFZhZqMqDyzMTQLWqGollT9CfO+5j9Ezd2ZgII4qw46Sif7TtOXfQ
	 82PTQqZ1AWVxG2XjfnwIRyXvHJJs0L5BkCHZ8q6exMevzjLo786DEgU2SsoM2FB7Iwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WNUTrOP0;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C59F606A31A;
	Wed, 23 Dec 2026 14:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C59F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WNUTrOP0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798035245; x=1829571245;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wNSzvz6ZKrV21OvgbdaBegOJ7nBw9cNaChL8v1cp7Rs=;
  b=WNUTrOP0SM0QwenHqOiZiGpfdHXrQZOgjdXxaidWGXUzgPzV3KHgzw1O
   zDonV51Z9BLS1YCiSaQnDzdb7DFoS7V9kfCrFpBLweILz5+Qry+UeYy/S
   RTpibJfEc4lIX4II0LNGvJgf1btbwthV9JJKSS9+00PvqVcaZQmKwzQaN
   iSJHGtYTSWVQS50GRXmw1onL0K8nKKK1qR/hqmWsnfbViWAgTAb7sUf5V
   Z1IcxyZZp6vbMMzJLvkk2AWlp0cmeaC8kt0GauTW0d69VaGRMuqncrr/P
   rdGEqfzCCEMjCoN+dg5DKD8F7FhJmT6ggldIkPkyD/7sMJt5641YjjQH5
   A==;
X-CSE-ConnectionGUID: UQZNQF7dSVWGpcASxhbWfA==
X-CSE-MsgGUID: v17q9cOvQBKwPYZFAvDBbA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7153691"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7153691"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:14:04 -0800
X-CSE-ConnectionGUID: I9Nu2ThRSvO9pywFoc9n/g==
X-CSE-MsgGUID: X3zhMmPbT2O8DFWxtHpByw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19318603"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:14:02 -0800
Date: Wed, 23 Dec 2026 16:14:00 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: bin luo <luob87709@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: buffer: protect iio_buffer_flush_hwfifo() with
 info_exist_lock
Message-ID: <ayvXKMtg9yr2BeZp@ashevche-desk.local>
References: <20261222111101.389-1-luob87709@gmail.com>
 <ayqae2076puN6E8q@ashevche-desk.local>
 <CALa7h7EH85YCS8jvWZGapHv2Dap0OouE7OY82sMvMnvsj2W-xg@mail.gmail.com>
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
In-Reply-To: <CALa7h7EH85YCS8jvWZGapHv2Dap0OouE7OY82sMvMnvsj2W-xg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 09:23:16PM -0600, bin luo wrote:
> On Tue, Dec 22, 2026 at 05:42:51PM +0200, Andy Shevchenko wrote:
> > Write message yourself, use AI only for the translations and may be fixing
> > style mistakes.
> 
> Fair point, sorry about the wording. I'll rewrite the commit message
> myself and keep it short if a v2 is needed.
> 
> > Also have you checked if any similar fixes have been already sent to
> > the mailing list earlier?
> 
> Yes, I searched lore.kernel.org/linux-iio before sending. The recent
> info_exist_lock fixes I found were for iio_disable_all_buffers() and
> inkern.c (fwnode_xlate and iio_read_channel_label), and none touched
> iio_buffer_flush_hwfifo(). The bug is still present on fixes-togreg
> and testing as well.

Thank for checking, make sure you put a comment (not into the commit message,
just after '---' line) summarising this.

-- 
With Best Regards,
Andy Shevchenko


