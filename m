Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385372;
	b=ztSGQekl7P7hRyWX+IYCBuPJ3DlSOF7XK8YZBZk6qpsaMcrJoAqy0iAtefHu42HU9/6Q
	 HSpbY2uHoIctNIvsbWa1cPgXKvSFDoR0cFWmCSfZUu1YjSE05tl7rKTSKIWOVjj5ouAVc
	 tXl/kI5wFty1OGybJ9zejiJ0rYLhdRsj+cp8AUpfWyfqejy8ZO3u1SwjgWqSu4BEQk9Uh
	 fEA5d4weZZonPBjOjvYscZLC65FRUUrS7zUN52df6gIO696/GiZ7TEQD0t2Bc2sYlfSoB
	 Fwtu229u3YLX2c11XZdISqqH7+bLpTFZMUlZYzKhFDVy8LSkg6SOe1R8sFRWQKyoZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=5cqIuJdsUM6QwLx9JPLb5+jMdwY3RztjXlfn3lt8OH4=;
	b=FfWiIxQww3bRm0YJAGGTBej+5yuHWvXDiKxGWujaGA7YH7wbxWKliJpDqvyQe0fJmvOw
	 zue/HtQZgT15RujBwGp3t3OkhSjEFrRLf84EV9+6fJLLd9aWvohMaxMSdPybBgBGvASqd
	 EcceGYZNUhxPHA3ls6qaoR9MJs0QD2Hpj/R7pG5AzGTM9ZnBU/lfFvEyVKrsxU6oHdbIV
	 9g2qRNwuLTPjnqb0lFZ0oLBj5rjLJIGwWOBHN6dVEG5YMF4UmQqjYco5EwhjER+CyXZW6
	 yZTlkx6XnXltbEa5Sgz9tUPHPwUfKmKVtD8mqlqyG6DA3MQEFfJ69jg0oD7HA08L+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lE30+Z6v;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241FB606A683;
	Wed, 16 Dec 2026 01:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241FB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lE30+Z6v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797385373; x=1828921373;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5cqIuJdsUM6QwLx9JPLb5+jMdwY3RztjXlfn3lt8OH4=;
  b=lE30+Z6v+UoBduZVdzXpg/kqJ7dRYQv5z37z3DjeNN2PH8V1NLQRyfIG
   tYtuM8u2py6sWeQ52gzZ1O21JSSynb/cJym/06zMmLZuuqK9totz0ojv0
   CMYXSoWxDlCF+XTBnG038RMHBGVQqyjcAz7GD95hGMdjvJRM0/juHBab2
   lSrvyAkxzKuS6g66K4hmcKz166EDUl62nZnQruH9x0UUgc3AnsPMSYp6Z
   wyWkwVDACguX79DW7lzi9DQCsnWtVL/A7Gn3AaRR5Dva0LJe2mhfxX/Bw
   dnVt+u4citIrsXBKKcxDWyg0wdYJ9uulKTMZFa5Mwz1ONqjLe0jVEGMP+
   A==;
X-CSE-ConnectionGUID: Oy9abs2HSL+bIVDNV5445A==
X-CSE-MsgGUID: GOy4LYbXTWqBodrzvVaO7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6407560"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6407560"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:42:15 -0800
X-CSE-ConnectionGUID: hqXE0SusRXOKTDIGp0UTSw==
X-CSE-MsgGUID: tG/Sz4duR8asY6u3zLXSFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16984185"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:42:12 -0800
Date: Wed, 16 Dec 2026 03:42:09 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: magnetometer: mag3110: Add mount matrix support
Message-ID: <ayHscevugoDYCWz2@ashevche-desk.local>
References: <20261215122948.81882-1-gerard@teslabs.com>
 <20261215122948.81882-3-gerard@teslabs.com>
 <ayE0ngRDEh5s8hlk@ashevche-desk.local>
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
In-Reply-To: <ayE0ngRDEh5s8hlk@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 02:37:55PM +0200, Andy Shevchenko wrote:
> On Tue, Dec 15, 2026 at 01:29:48PM +0100, Gerard Marull-Paretas wrote:
> > Read the mount matrix from the firmware and expose it, so that user
> > space can account for how the sensor is oriented on the board.
> 
> We need to have this be done in more generic way. See previous discussions with
> Jonathan on this topic.
> https://lore.kernel.org/r/20261205004836.6dc38fa0@jic23-hlaptop

There is now an RFC series

https://lore.kernel.org/linux-iio/20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev/

Please, review and test that.

-- 
With Best Regards,
Andy Shevchenko


