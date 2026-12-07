Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656940;
	b=Jzq0p6nndbItdGHbMRpFma+HWMaHw8b1UHXDbNB7mgHhtxnnS1OzuUSvU39OiDjvPjwo
	 +GEDTzhF8qogZl1nzN9vg/2FZTwpQQlWHYp927tjS2V4tl/SQdnqbGBeBJOFQqJMkbcNy
	 wDKGrP8a3zwVpz5AXgEmy/hKf8FFBsZPkSGqXAT6VpNcrmLrVzeQNyY4xKvHhMn9hNllu
	 zHZ7NQWowgHyMOcE4UI7+McPWI0c+hcvqujjjjg9ASrwQPFNL0NCX8jAt2zV6moWOLzFJ
	 xtMP9lENkZVF/+uWcy5vlPF5fqE0LMrUahDSoQQuhnmbVRIkZ4F8MIJA9l/yyupdntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656940;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Dmcp1g1eHYQbQQzb1Qn7ebaRQ89E9OSgLEDBEGATFSo=;
	b=Uz6osmq1a4ShMRMHRmdywMOtnJS2+nzD8CxTrkZDzkVFRsKX7CrEAlD6HsH9XqV/XhD9
	 qYPH/6PmMgan4eF++hl2e5kVCyiw6IhCy7l9buz1jErQY0ZQCfOtkCFKc09e98aYfUI5m
	 ai+JF0KovrrrKnOxhsXORX2Nj1UWkBMQQvhZcp8mAsf1go9mbEnle6QNDa7SH9mTuUM0+
	 Sr36rL46onvIBcenk0ENSTcItbCEHHfOyviwYZq34I91+WLaq6/lFmaJZoH6GonAWYM6y
	 78A/d8JQ8W3DkbKMK61u2ea06ij8Po0JQRlTrNQ6lBad7telBh+H0OjwunQZgjENixQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a7aUPc9c;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F03606A338
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F03606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a7aUPc9c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796656933; x=1828192933;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Dmcp1g1eHYQbQQzb1Qn7ebaRQ89E9OSgLEDBEGATFSo=;
  b=a7aUPc9cr71jz9dC1emeOvROVcmaF3pEylhS1vtzBU94RLEJ4ckckdRw
   eXdAnotm06ydAXNhRj5Xs/tDlUkiBTcTvFQ1bWREnCt6AAOYqC1N5hYDx
   eQq8bt+tXyuK6t8xAh+nBtIxteiSBN+xSO3Ni77xz9SguT04LtRynPGsV
   yxruPtpJRf0Bpc4fovt+sJt/0YzbhrUolyxzxGaJMsxdfOR9t26HeZ+dR
   zH/1Sl5RweBU4FkuofXO38qfouMtLXGbLllRT3frJbd65k5+zobrf4wVf
   byujLpKPOETVOYDt22771s0mXIG8DVQTgOwsaEG7mbccHS1Q+X5ILQn68
   A==;
X-CSE-ConnectionGUID: cJhMfcMSScSEzIEAtBa2PQ==
X-CSE-MsgGUID: 9qHlNMJPReaSNoJ/Mmp3fA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5576221"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5576221"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:22:06 -0800
X-CSE-ConnectionGUID: l1OpXmxtSPmt7UpgBzxJbQ==
X-CSE-MsgGUID: 1ww0aXhWQKGh5WX+TEbsog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15031232"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:22:03 -0800
Date: Mon, 7 Dec 2026 17:22:00 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Leonard Crestez <cdleonard@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: pressure: hp206c: Fix NULL dereference in probe for
 ACPI devices
Message-ID: <axbPGLPyx8jD_Ufa@ashevche-desk.local>
References: <20261206-kbug-l2432-v1-1-03fb470bb687@illinois.edu>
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
In-Reply-To: <20261206-kbug-l2432-v1-1-03fb470bb687@illinois.edu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 07:03:47PM -0600, Weidong Wang via B4 Relay wrote:
> 
> hp206c_probe() takes the IIO device name from the I2C id table entry
> returned by i2c_client_get_device_id(). An ACPI-enumerated client is
> named after the ACPI device, which matches no table entry, so the
> lookup returns NULL and probe oopses. Use the fixed name "hp206c"
> instead.
> 
> Found by a static analysis tool.

A few minutes session with AI suggests that there was never a device
that has that ACPI ID (nor that PNP vendor ID was ever official, and
I have checked that myself).

I would suggest to drop fake ACPI ID altogether.

> Fixes: fa4c9c93e93f ("hp206c: Initial support for reading sensor values")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Yet, the patch that moves towards chip_info (or simple naming) like this
one is okay, but the commit message should be rewritten.

TL;DR:
- patch 1: removes fake ID (you may use Suggested-by tag with my name)
- patch 2: as this one, but with adjusted commit message

No Fixes tag probably is needed as after the first patch there is no
such an issue.

-- 
With Best Regards,
Andy Shevchenko


