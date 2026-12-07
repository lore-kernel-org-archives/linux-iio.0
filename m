Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656961;
	b=xipvO+z/aIXJZJYUrWUqTzlqwQeKLVEOq9YGdSBzQg8ijk8/IyOV8Q3ThYHg47fSosxY
	 GLW103B+Je2DZoHPQZGxNKJ8hOucjVBHVWPohc4t1TdbtAAyCQ7iVT/ZM+T1wN5nDOYEu
	 OJNIsk5IyWAbH1abd1s/q1NpLs1nqrm6Gbkh8AEFObDEwS4nhvpixTjY8OgyO6CnYE1Ve
	 crGA5whq8vv3vGMcR2xa5b/nCELC2zxlYomO6XzVkCHWW8qAjYQ5rFA4FYZG4aJtWTGiX
	 4UVdxBXyBeTRDaw8OMZEEMzePm5fMMKhLYS+gJf75PwneerfSMpvX2t1x9sIpe5V0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656961;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=L6j/EKz8xq+wS+wA2iQJm+5uCRtQFo6/Bd3iXWxxUuc=;
	b=4wAnHiD5acCMdpD6LjB5uuh6/e0ZvdEBxY1Jt1U1Uokvgruh6klEngGh9m/ZuwFGLJS6
	 zWJkMSx3InfoljBQj3vXLWE0xfIG22SDlz/3kxJwq9139qrLPZoMO+Rwwkj9vBnwFHmpk
	 jzUGi9CBscquxbwXx2AGdo1K3b9glkyVt1UCm0qjG6Rg4C1ezqP5gR6OVJjFfbpftIWEZ
	 wvq+uENJyKcov9dn41v+fp8He6TXN3yOEGM05qYvtwVDsfS085/Z26R7nAwx17oFbE+Qz
	 cMFcKs3PUOvjxgV2c3TWhkl0XuR9Ae5+VLgKxWop62k4AhrP0HdL5Zy/bAAdeSHugAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=igKUczXl;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A41F606A691
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A41F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=igKUczXl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796656962; x=1828192962;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=L6j/EKz8xq+wS+wA2iQJm+5uCRtQFo6/Bd3iXWxxUuc=;
  b=igKUczXlc1aDJVv6bc+8qTC+Fyi/rwC6TiQ90eCBg+QYPFlZUwA4XN5H
   InYlEH0o78+pmoLH5d9m7PMBzijwa+QgPn8kHoEqokp/V+y6HdhZ96xFI
   xGgovjDkYcK5CGnNazWYYYgOMBEZr5OMXvt6QbwktB5f8TtebIX6gS4vl
   1cJD/6DKVjhWDG8h66egsAhPL2MD9vDgM0bVEbRbW7E2It/aSuun1DG8w
   D68BayCiS70Wilf7IqroLfnvZMJwlI80kYkhUIQVNSJbUxBhg8f0fdgL/
   EiYyscXSI72SXsMsgYWG3fzwQ7TLtMm+2bzLyT8f7OJlKzkKWsiTx2JRI
   Q==;
X-CSE-ConnectionGUID: hPgbwVfnSmqGiPirTGs0qQ==
X-CSE-MsgGUID: WVSF7EhfShSs3lBXc9GfpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5579226"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5579226"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:22:41 -0800
X-CSE-ConnectionGUID: L75Iyf6bSJ+/qa81BA6k2A==
X-CSE-MsgGUID: bR7QMz8bRa6D8rOxpztJsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14936303"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:22:37 -0800
Date: Mon, 7 Dec 2026 17:22:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Joshua Crofts <crofts@kernel.org>
Cc: weidongw@illinois.edu, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Leonard Crestez <cdleonard@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: pressure: hp206c: Fix NULL dereference in probe for
 ACPI devices
Message-ID: <axbPOhANeLEf9tSL@ashevche-desk.local>
References: <20261206-kbug-l2432-v1-1-03fb470bb687@illinois.edu>
 <809840a5-d99e-4103-9764-261ea560124b@kernel.org>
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
In-Reply-To: <809840a5-d99e-4103-9764-261ea560124b@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 11:48:36AM +0100, Joshua Crofts wrote:
> On 07-Dec-26 2:03, Weidong Wang via B4 Relay wrote:
> > 
> > hp206c_probe() takes the IIO device name from the I2C id table entry
> > returned by i2c_client_get_device_id(). An ACPI-enumerated client is
> > named after the ACPI device, which matches no table entry, so the
> > lookup returns NULL and probe oopses. Use the fixed name "hp206c"
> > instead.

...

> Makes sense.

Yep, but read also my reply.

-- 
With Best Regards,
Andy Shevchenko


