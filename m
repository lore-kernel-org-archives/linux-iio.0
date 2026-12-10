Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913361;
	b=JTlHNe7weUimkXkDTLPrw3vLsq0KUMfs4vAdPZJ2DpwjNEQcxsjhEMEcd0tMA+zx0Amr
	 0MpSLPyLBxkMiIXpi5R7jP9Mru06WbE6RnGqcL3SNsyahGNBk/AocgKgmdYXIcyCs+CMm
	 VlCWtqlXiTIruX7+MP9SoBpWs92nL3zp+TzAuaFGinXPBsQPIHDQq0toCQX7lCaqZaAe/
	 kLwOByye4pMpExE5HYsn8GMOBVi5hPJWpm75ZAd+7C+c1S4hlJE+ao3yVsFWSdHNNu7jX
	 BRORdZeDaKF6I6TSgiGeWpDS6kpCplJmAReSGeHF5YvUhQsqlGxF2Ac8wojaF1p+AnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913361;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=G06ttZkN3Cgkmuc+B4+bjctFjYqrvil1G763972wkX4=;
	b=UhwPkV45hGSKTvs4L2HyoblHtGlYJpnEuCmmMHGNVr3Ji8YsIuqnXI3m0sYXMw74Tjr7
	 sJAzR+XQJDTqj8MlZ39j6ENM919SuY0KaEojnzUg7dF99L+J9TCPMuIMONNhk3gdec51A
	 jz7gt5Jw+MgCyGq5pcPOHP0oF/XLJL5CEschyV8zs597hIm0YEGV5R+6vbnoaDsI5Tk8J
	 hAyIK0hj3HHyISn76pbtRvGfWx3MiPzxi8kpju4fH6fHljHh7/G1BrHY2gjD96pXw/ncH
	 xUHCtjbUhMVh27corblFr3PPhRlRNLhKU/p7yBBtR8XzvmgMrgoVvglEExopLonqaqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+bl+Q7g;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278A4606A338
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278A4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+bl+Q7g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796913361; x=1828449361;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=G06ttZkN3Cgkmuc+B4+bjctFjYqrvil1G763972wkX4=;
  b=A+bl+Q7gfuphM4GvD5gVD7epsC3DSanFmcN1lF4gqDm1pZjtB3bRvAqe
   Dkl+IRnIc/AUCxxzuokMaCh+1b4Xtdpyxv9BbNFbkZGpfrmyjdahAgDIc
   GgdHfB7jnPe4GNLfgVgW0wWls1637z9ENiQCxiLYZUrnv3IzrRXjRtlyn
   gp/US+BPSzmOqAzBUZCzqdKECuPtUEuTv4bnPyVJzGi4HH8JdlaeFXZL4
   fbwgoK/2XM3BKgNrAg9qwZMXheaJ3V+PcMNZcg+vS68zD/zPovUiKhKcS
   7reXdci3gOib1XlYh3sudtgkntBDv3u3P7pBKDjQcZBlxNm9lkdOgUU+h
   w==;
X-CSE-ConnectionGUID: p0+V3arPQEuMZNOwZvNJUQ==
X-CSE-MsgGUID: lI/1zphSQaGz/koHxZdv0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5816501"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5816501"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:36:00 -0800
X-CSE-ConnectionGUID: gr8c/6mYQWyLI8O1/uZPeg==
X-CSE-MsgGUID: qupga7k/SyiALp1SfNlCaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15620435"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:35:57 -0800
Date: Thu, 10 Dec 2026 16:35:55 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: jic23@kernel.org, linux-iio@vger.kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, Michael.Hennerich@analog.com, andy@kernel.org,
	joshua.crofts1@gmail.com, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 1/2] iio: temperature: max30210: drop stale STATUS
 flags before enabling a source
Message-ID: <axq4yxDOsShbeODD@ashevche-desk.local>
References: <20261210105021.426-1-johnerasmusmari.geronimo@analog.com>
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
In-Reply-To: <20261210105021.426-1-johnerasmusmari.geronimo@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 06:50:20PM +0800, John Erasmus Mari Geronimo wrote:
> STATUS latches the A_FULL, TEMP_HI and TEMP_LO flags whether or not the
> matching source is enabled in INT_EN, and is cleared on read. A flag
> that was latched while its source was masked stays set, a stale A_FULL
> even survives a FIFO flush, and is then serviced together with the next
> real interrupt. That can push a spurious threshold event right after a
> threshold event is enabled, or make max30210_fifo_read() read a full
> watermark from an almost empty FIFO.
> 
> Move the STATUS handling of the interrupt handler into a helper that
> drops the flags of sources which are not enabled in INT_EN and services
> the others. Use it in postenable() before the autonomous conversion is
> started and in write_event_config() before a threshold event is enabled,
> so a stale flag is cleared before its source is enabled.
> 
> postenable() used to skip the STATUS read when a threshold event was
> already armed, so that it could not swallow a pending TEMP_HI/TEMP_LO
> flag. The helper pushes those events instead, so the read is now always
> done.
> 
> Take st->lock in the interrupt handler so that the STATUS handling of
> the handler, postenable() and write_event_config() cannot interleave.

Much cleaner now,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


