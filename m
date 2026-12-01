Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120998;
	b=iMpX5pIZ1Zqt/sJpD7agUCDb0a5hHO+bQsS0TZxMzo6TWsBCzGiRDPHlWQn5OocHrfTJ
	 0rpw/txMXV3jPAUYPiXiOA9N7g0ReLvvUokcwjCl7wHN8HlXT4UQXq2CVl+kEi/uMi3A4
	 wugTR1u6PweKtzOU9Lgf+enzbQI+E18VypMH+2fxI29LEeAs50HHyIwHsfChre7SXr8Oh
	 nLJGhBWw14selzPxM2nEDlL7ngfdazKH1PMeWVEuATKfY+0xc33hqXZjN6o+o5GSH+PFf
	 Bj4hZNiN/8E5hgZfvIMUmBPqL4kQEGpU4aFssJwHyVkBTgGQp2JlOi0r0uItB27YEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120998;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=s7d1WmjAPPDAWF69Zigq5HTB3CiO+zsE9MjbQi7+wSg=;
	b=4mWiIyQD0Ufld2unBFOXzTzaVjbzHrzqPfP2Uq7ADRXT55FuQHp62RMLUqk0/OrgtwLS
	 fVgRNwxeOhVURYsYQOhvCmmvXwYN46flW8oIxMzNxT/KLdWyIjJJAncIM2XX8WHIZbIKB
	 nPfxx0lYQ2VEUfWeK4vfPDu5xvorezGjjRj79W+3YfSIrvuF0ZYjFlXOY5r1ugPcGnqhU
	 CM8EYS3Qiy70AiI+ETuwYKT1sJcQu5zUT8meiUiWy+dMBfOziNwIRL56prxKIIfETWVfS
	 edRWv9iVDWwzXjI4v4j6qVV3UUytos7Zl21pIcYOYkEOmkfrbwvakIaZEEeBeG6x/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Xg/BK2+T";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E316A606A320
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 10:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E316A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xg/BK2+T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796120998; x=1827656998;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s7d1WmjAPPDAWF69Zigq5HTB3CiO+zsE9MjbQi7+wSg=;
  b=Xg/BK2+TqaBDHwRNlAgVviL4xzisTVNp9D4fLHcgWHbitQgwMCNtugCU
   HVzBrtESzO4roopbd7ks8GJ7wfuTI9+XEHbI99CJHaHAQwaN+DWtFIlTW
   C2jxdBCP5dsBE65BupxBaytnFZOZhGDHKW3LarkcdmWmdBWXNmjvisU1s
   LP9lAPMfsPiUUzSnsgFKMT2HUYp2AihkCgw8kueYrqXw6h5npPwQJvbzb
   pxvhTFj4iJ1MHgyDLF3rkQMQ+9qi7fzMoNiKaEOmHIGiURLArQjormQAe
   vBvzIle6WmyiM/TwdHVdgGWoHvgvF+ntdT8eArHs3TYR6FQ0EhSE1HuLB
   A==;
X-CSE-ConnectionGUID: 4ipmRl09Q+yNaDV1kklwFw==
X-CSE-MsgGUID: zXfcpl+lS3K7WWQ/kXzv5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4996878"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4996878"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:29:57 -0800
X-CSE-ConnectionGUID: vucEYtzeRRe4k7lFPrJ0Kg==
X-CSE-MsgGUID: aRx5tFslQWmj0vrX4BsTUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13514519"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:29:54 -0800
Date: Tue, 1 Dec 2026 12:29:52 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: hexin@hexin.host
Cc: linux-iio@vger.kernel.org,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com
Subject: Re: [PATCH v2 16/18] iio: accel: mxc6255: support mount matrix
Message-ID: <aw6hoAxd_hoYULZJ@ashevche-desk.local>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
 <20261130-work-v2-16-9eccecc71702@hexin.host>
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
In-Reply-To: <20261130-work-v2-16-9eccecc71702@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 02:29:45PM +0800, He Xin via B4 Relay wrote:
> 
> The driver ignores the mount matrix described by the firmware (ACPI
> _DSD "mount-matrix" or the devicetree property), so the orientation
> reported to userspace is wrong whenever the sensor is not mounted
> axis-aligned with the display.
> 
> Read the mount matrix at probe time and expose it through
> IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

...

>  struct mxc6255_data {
>  	struct i2c_client *client;
>  	struct regmap *regmap;
> +	struct iio_mount_matrix orientation;

Looking at number of patches doing the same, the proper location for this most
likely is IIO opaque structure with the parser filling it and IIO core handle
without exposing to each user that needs it.

TL;DR: I don't like the idea of duplication.
Jonathan, what's your view on this?

>  };

-- 
With Best Regards,
Andy Shevchenko


