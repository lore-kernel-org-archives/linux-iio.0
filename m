Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405486;
	b=UdIHJDWflq/ws0Z1Z29AIhTsy3BK0XNmMXtG4CussjWvXLhu+cTHJga7CnGEgkENKF3u
	 6bC+6X97yzEYA2ilQzNUkfGSI3Wzv6P2Ic+SWWM9bQAQvbd7BHE1UvVJlfEdP4E9q71H/
	 Jf2Vc/xdhW+OCCF4i6KH5rF2KaF462oAIS0qg1PHO0loXDzI9woD8gNsdbeYe0MgjplUR
	 UhKjueXUgfWYJ3l2jrEnbaE8EjgrHxqhXjN6T/p1X8NAxKoR3p74FaVKLW17Qxx/sFD8K
	 KzDN2TpgBrHCIsLpM0XkMm1zRt8t5qWbpZzAqVc1h14A1OYAlaHSlIKbHzJkp+CWj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405486;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Ac+gWSfG01g7hoUM2hkyv/sURxJG4s+nDEI191q5FR4=;
	b=xHNBROvx5Pfu6hKAGbTz4Rwuv2g6cwf/9TClp/yYcYovspq0EqEGLBleqMoJN7qPp5po
	 +nf+4DdLZW6wrnyugtE9wzeipDBCPgPUOldp72wpb1s026PWj8Ka5TR5yOZ0smUG79VoU
	 6uqdUNL4DMcPBqkeLhM2MGld7oEZFlAa0S8ItvjnmC6910jvmJQ/3eMFT8uhWbd6I3rVu
	 oLEssmWhK4aBTXQNrg9wY11j6qiRJPeiRSm22bzECVDs/AwhdpMEJa6BuSOQMxEtUJ1gA
	 fxd16Hw4GLisVKDtmPXu/h8exMy+lEuQ/rcdc0XCChhP7MlGoJ6mnURceQI+xTWDHZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HUqSXpM4;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CDC606A322;
	Fri,  4 Dec 2026 17:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CDC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HUqSXpM4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405485; x=1827941485;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Ac+gWSfG01g7hoUM2hkyv/sURxJG4s+nDEI191q5FR4=;
  b=HUqSXpM4JMX0v6NeJFbdfh8DYdevTZiDczU9mNUJX9kL+NjEdoIN6GI6
   ZrhcbYvcq6SiPZYzNNKDZJ4RJl2XJ2Hp+25um+xtsFb247lpKLZNDK3dH
   TZE2ih2ZXZ8T6kO47KF2YNRQGub5lQi08ivqYNy/vaLyxIJsZUOyWMg5Z
   YQJc8sWCN9ZfIxtCb0kfjvqJ9ezpDQhwVg7HGCXFv2M0RQjVIAdWcVWUg
   0/gMMmgp+74bUnAFSqiCuU0Qm4XzYLur2qj7KzkZZjWa1nY0PVtILlBL+
   EF3CcafIOPAIBcIB9Vnqd9mgoPAjSd0vhFDrrj4pdLfD2tE1tBcXCQ4CV
   w==;
X-CSE-ConnectionGUID: AzbeCdvxScKxZHufoTKdhQ==
X-CSE-MsgGUID: rh2gYexhSPW835FEbHO3AQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5412142"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5412142"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:31:25 -0800
X-CSE-ConnectionGUID: tHrsy6kZQcqP+/1MNbu5Pw==
X-CSE-MsgGUID: iGdsAA3qStSUSjxCNLGoWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13998719"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:31:23 -0800
Date: Fri, 4 Dec 2026 19:31:20 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: proximity: sx9310: reject fractional event
 values
Message-ID: <axL46K69aR67PnIl@ashevche-desk.local>
References: <20261204163201.924347-1-kapoorarnav43@gmail.com>
 <20261204163201.924347-2-kapoorarnav43@gmail.com>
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
In-Reply-To: <20261204163201.924347-2-kapoorarnav43@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 10:01:56PM +0530, Arnav Kapoor wrote:
> sx9310_write_event_val() ignores val2. The threshold, period and hysteresis
> are all integers and are read back as IIO_VAL_INT, but the core parses
> writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
> as 1 and -0.999999 is taken as 0.

> Return -EINVAL when val2 is not zero.

ERANGE is better.

...

> +	/* All event values are integers */
> +	if (val2)

	if (val2 != 0)

slightly better as we operate on 0 as not anyhow special value (in opposite to
error codes).

> +		return -EINVAL;

-- 
With Best Regards,
Andy Shevchenko


