Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338281;
	b=Q7gXviAi4PyLEYX99IHadxCPuL7pYW+jwZ39Op+Pv6CyoKIKkZQ/dR+6uKeA8Gj/gKrh
	 3jjcS0MpusgESIKOKNoRYurxWZXcS9kLDxnp6FVPPKdcKf6740dKrh27Tl4fP//49YhJU
	 KyG2sVvDZHsswtHmwgu6Y0KkHhWTV8pcvd1EFep9/C4J7wD4DMmJMRuA0ZFNZfY2wiHaE
	 tywceWoWBnq37CSP4pgyAqWKXDAFwysMHpUJmhgDzoUPwS5e6XGHnoS7w2sn8zE7tc+Uu
	 UfvYb0iO/4rpAuRQJ2nsfp2hGwMX0YJIqOgEEgM+PAyRLVpEOxd+JXcSvAss1Yicpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338281;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3yNJpV+Yb9VWYV33tSKXJjjdFl0UxUMpSahFvConZlQ=;
	b=ej2lFP5hFjBY6iJ0NAXmKr7B7BkH8q19Jya5S702gV7UE24I+hPhiMmW29MngwjgN9y5
	 Rd6MF+f4Elqszb5EGvr+IKL8fV38L0rZZo3JvIzdvdQN+n5RoLqZx73NNOxIAPYwInbw9
	 j8Kw3IOQh+uFL+3ZvzA+cKKF1A4hp4fgkHF+avQDe1exIRFFqcQWh5n/N4yamRgdCMAE0
	 5ZdljJZHmxTYKt+FO/2nwo4/+lCA/OMUEeg5qlVo1at+E/jpALGqk5NgHwnVb3cMUBZjZ
	 qPXnCwFE4k85+ByVA0b9fH1eKyxewESAitQ4rE80HpIaJqnF5aKuI4iwWcfb7k/4NbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UmplzsUm;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21672606A327;
	Tue, 15 Dec 2026 12:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21672606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UmplzsUm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797338281; x=1828874281;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3yNJpV+Yb9VWYV33tSKXJjjdFl0UxUMpSahFvConZlQ=;
  b=UmplzsUmsnrmJiYlphbA/kQMpGqE4tpkTn6rkK3mXHGN0tlSEQwl3j/B
   gIS4HOff0rejKjCvBZTLGVBU58Yxp8X9QOBcSggzu+nQd6EuWpHHSqixQ
   u1qwQVkdopdJYFHRyGoL62q3kEwDlsjAXC5QbrApMqer6HUaiX4dqKuOL
   tO8KclQ4SaE3lVKR1AbCVEwdTwowW0bsL2ZKIRScnwoiPnUHDTl38ohmE
   nx8VxLW1FymPwmbEy3ERhfETAVYiXLIBKbEPSt90lU0JCYAGW5Jx5ouZW
   AjdLyga8QYhUG2WsYp4ea9/P8ssDJ3M028P2AbP49H0XS1zrHb5cIT4J8
   w==;
X-CSE-ConnectionGUID: 3U6kWbCIRHyH80OcgSlDPA==
X-CSE-MsgGUID: rTJEFOqIRRqnZ3O5g1IBKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6388457"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6388457"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:37:55 -0800
X-CSE-ConnectionGUID: 33yjuwc/RZCxJC0oNBjvgA==
X-CSE-MsgGUID: LUAjq4t0QLKgoHoVXQc2ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18644851"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:37:53 -0800
Date: Tue, 15 Dec 2026 14:37:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: magnetometer: mag3110: Add mount matrix support
Message-ID: <ayE0ngRDEh5s8hlk@ashevche-desk.local>
References: <20261215122948.81882-1-gerard@teslabs.com>
 <20261215122948.81882-3-gerard@teslabs.com>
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
In-Reply-To: <20261215122948.81882-3-gerard@teslabs.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 01:29:48PM +0100, Gerard Marull-Paretas wrote:
> Read the mount matrix from the firmware and expose it, so that user
> space can account for how the sensor is oriented on the board.

We need to have this be done in more generic way. See previous discussions with
Jonathan on this topic.
https://lore.kernel.org/r/20261205004836.6dc38fa0@jic23-hlaptop

-- 
With Best Regards,
Andy Shevchenko


