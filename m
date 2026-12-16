Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424137;
	b=kr4qQeGwsr3JSDw+p7OSBTB2lxNMnJcEQCUWiBng4yetIya9Kujq4/YFXKtT2Ko5qEnK
	 poF1r0Fi4ck9Fb8xhdc4dhAYydxiu55KPHFSPAog22dSGitMtueJVNg7u+14lfZvNPY9D
	 TGdej/2rl8uPtwhSb8MHvCkeTkGXeUfPTwSvc8WTbQaAu1fIyUQ+xel6CcibrA3rTeytQ
	 FymW8RbkFwOdGG89J1DJMAex7GKboDd5wUZCFWTvDdZsXSbNppQ/DG8lUsExuR0T469pH
	 /ewjMtNKCRvvKLr2RK51+XRtcF2r09so/XkPw7Rd6GLsD90qCDE64lzceeYSG7b7kRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424137;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LWDTozoZ2gzPWtzahGBrIdLsyKRA0DZG81ZoHmMe6AI=;
	b=mlaEtYMv9y1z29yTEbxGcKiI80wk57UB5NIEuivNmOnCVHNq1nbfVLemy9Yz69GRG8y9
	 PQAUp4BonYCpAZcBl1cWmpZ2kl1juDYuCqXi+vnLce+7zzHaJOrjKWQUOMuYf4ZfjHeYx
	 lSo4ARPRGwmKthiEszDLGklCQGJdg5zeaqn+ZbzsEX31oylY6yFGTprslbSxIFrjH1Ksn
	 qhS3eGFGzEOiB5C2BfySruHW5qGhPlDrXvSqcNZJzVcyvdUChT1rTvG7ojc5FV8McORNw
	 iCW8m9DKTiN3tJqKMm+nT5gdbLysxq2y9AHiHHju0TgVZZhdC6QqkgGBfp9uYz/3sHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jxtqP/gj";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11741606A329;
	Wed, 16 Dec 2026 12:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11741606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jxtqP/gj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797424138; x=1828960138;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LWDTozoZ2gzPWtzahGBrIdLsyKRA0DZG81ZoHmMe6AI=;
  b=jxtqP/gjGCjTsA/xQBY2vTatGfiBQFBuI4a+TwhTtR627t9UmBknC/xQ
   zkl1Ny7w1osf1idLUdYbdns59w7hCdUkeWiWlp6buAsnzQkDWRgN4ic18
   G6rAMVHSBVHaPV4Pz6qrHMaRCMCBc24zxuTwN/fgRDxtEPQEFnll2YOdX
   szMzSWoDAVM52HeHtBK00TV/TNKbXtkiQ+OPxP9zjaM8FVdr2UEGS4bB/
   9usCRk9vsoPMjIRYPuh6nuv/ZG3ZOodMrZRPGHAXTk19FNSyFPXWjzfSj
   lGzEzX8Futic5Zlc/dKGBjO44nW5YL/Kd3JDhqzEWkmSHfk5AlMswuBBR
   g==;
X-CSE-ConnectionGUID: M1iSjMT/TD+SqfCWUnEtFA==
X-CSE-MsgGUID: rasmzfnRSxuV5b7nAdaEpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6639216"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6639216"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:28:57 -0800
X-CSE-ConnectionGUID: U072XfnvRDaPMvfAY0YcCw==
X-CSE-MsgGUID: eoHG6aEhSOGhmHGOE0aPJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17275360"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:28:54 -0800
Date: Wed, 16 Dec 2026 14:28:52 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Joscha Loos <j.loos@posteo.net>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: buffer-dma: reset next_dequeue when buffer is
 enabled
Message-ID: <ayKEBPAfe88btQHq@ashevche-desk.local>
References: <20261216091838.1713731-1-j.loos@posteo.net>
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
In-Reply-To: <20261216091838.1713731-1-j.loos@posteo.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 09:18:43AM +0000, Joscha Loos wrote:
> When a DMA buffer is enabled, queue->fileio.next_dequeue indicates
> which of the fileio blocks will be read next. The DMA controller on
> the other side (e.g. an FPGA DMAC), however, always (re-)starts
> writing into the first allocated block whenever it is reinitialized.

So, do I understand correctly that this is the limitation of the certain
DMA engine?

> If userspace has previously done an odd number of refill() calls on
> the buffer, queue->fileio.next_dequeue is left pointing at the second
> block. If the IIO buffer is then destroyed and recreated -- which
> reinitializes the DMA controller but not queue->fileio, since the
> queue itself persists -- fileio ends up reading starting from the
> second block while the DMA controller starts writing into the first
> one. Userspace then reads stale/incorrect samples with no indication
> anything went wrong.

Okay, but I can't read it clearly: is it independent issue to the HW beneath?
If so, drop the mention of the certain DMA engine and phrase the commit message
in generic terms. In the comment block you may add the details of how the issue
was found, reproduced, et cetera (which are useful for the history, but not
so for the commit message).

> Reproduce:
>  1. Open an IIO buffer, call refill() an odd number of times
>     (e.g. 5), then close the buffer without an even-numbered refill.
>  2. Recreate the IIO buffer. This reinitializes the DMA controller,
>     which starts writing to block 0 again, but queue->fileio.next_dequeue
>     is still 1 from the previous session.
>  3. Read from the buffer: fileio returns block 1 first, which the DMA
>     controller has not yet written for this session -- buffers are
>     effectively swapped.
> 
> Fix this by resetting queue->fileio.next_dequeue to 0 in
> iio_dma_buffer_enable(), matching the DMA controller's own behavior
> of always starting at the first block.

-- 
With Best Regards,
Andy Shevchenko


