Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636476;
	b=S47lv4q3X1HPo/iFaYouQFAyXm9eLD2xjt1j/dTRi2vekr/qJ1L3OrK3bAqIozTsy21n
	 7qy9VS5wly8aUxbtQJpt0GglI93ty/f7c0XUAqKLxr5bTm7hEC4avvjcf/H+xfPVKisCS
	 qB8wJIEcnKFY4nFPgkT30d4B24nwZ+PRUUSeCsU9FJdtFdJe5Tlq0oiCgFhLOQ8Qtw++O
	 2MmkblaO6Zw1R41/WEDraYwQmTghYzJLQ0y1CYyAi9jtcxkmxxKfXB8CVLJTTgUfOz/mM
	 XP6ZFl0H30JwtrUfoJRsZ/wahGH+yMNDZN1UDhWg0YV+rN6HcDEJiYUi7pZRuxavg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Bt1cc8g4XE8ryyc+izWCIx1np0o1LZVYSaiXW15Log0=;
	b=kxsBWdbllUK/4Fhal+hvfNHJpo1sHP7qBzyichi+Fv0u1NbYop2KGea45/I7aiPv6D6T
	 g0u6MtMw99iFqP41XBDZWZ4nqvfLG3UokeFltMeQ6X6dXB+eqKRev23OzySSMyiSsz45a
	 oJ3LOjDrow7n1AR9dRyqen95q0+9udeOUVdfD/KepgPghXWpqUC9qWriPzPd5BvidLitg
	 63pOq7GIHhfAHG8YIK/ETHuhdM+S4lsKlUtekkgzaWdoBvgFmOyrR0Ci3u1lB3NVZjIfV
	 /hMFPo4fTnqT4dODTpPI+I8wD5hprU+GsPAbYKzGh8m+CYbjn4p15sMXt2wulD9qD2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYgywqnl;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9DC606A31F;
	Mon,  7 Dec 2026 09:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYgywqnl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796636476; x=1828172476;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Bt1cc8g4XE8ryyc+izWCIx1np0o1LZVYSaiXW15Log0=;
  b=YYgywqnlUFGnHAxae4ugBCtSbTZbdfyalsw0PRJLJrUt+KDMx/RaP+VJ
   s27BD5QK+DS596g4ZoLDHveoS50AQOlHvwnlXSu0fgR4ecbzrBVsDF7HL
   zte5YuXA2XqJtCcR3Bt78EOid6dcxJudTXsroi5ELZufqIKWo4W92yO/d
   LhvnDHOgy5LhAiluv/iRvaLAsrBE+IpChBp3CwrAKCkW0RhPSOKVlcL4Q
   gXFkbVivaMe4v2D9/0xDQ2nWUuGYf/0r48epPp5lbcRK7ucwTD6xi9m5g
   xKqmLC/CQOE9ZLs/fFKJcOhPZTZU6VG4MYxb+pUaza415lHeB0YhlrJJx
   g==;
X-CSE-ConnectionGUID: ALtc6P5ZRTeg+HJlk4R6iQ==
X-CSE-MsgGUID: 6b0I8AlgQVqq/nxqpFc0QA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5444660"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5444660"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:41:16 -0800
X-CSE-ConnectionGUID: EXPfZmHgQnq1wa14zw/niA==
X-CSE-MsgGUID: PyjFa9iGTwiurRwwxZuFMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14520707"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:41:12 -0800
Date: Mon, 7 Dec 2026 11:41:09 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Cc: Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>
Subject: Re: [PATCH v3 1/3] ASoC: codecs: nau8360: set val_bits to the widest
 register size
Message-ID: <axZ_NeJwcdsysuOE@ashevche-desk.local>
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com>
 <axE-k8qzXfr0lCP8@ashevche-desk.local>
 <CAJsKa+5ub9gvgXt+K-kT7-MuvGLCAWhs4OC4dQqYHQMCkSdXLA@mail.gmail.com>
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
In-Reply-To: <CAJsKa+5ub9gvgXt+K-kT7-MuvGLCAWhs4OC4dQqYHQMCkSdXLA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 12:12:21PM +0000, Raffaele Tranfaglia wrote:
> On Thu, 3 Dec 2026 at 10:04, Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> > I was asking last round (and sorry if I don't remember the answer) if we can
> > use val_bits == 0 in this case like other custom cases use?
> 
> val_bits == 0 would work for the writes, but the users I found that
> leave it at 0 (ad4130, ad4170-4, phy-cadence-sierra) have no cache,
> while nau8360 uses a maple cache. With val_bits == 0, cache_word_size
> and val_bytes become 0: the debugfs registers file prints the values
> with a width of 2 * val_bytes, so they would disappear from the dump,
> and regcache_get_val()/regcache_set_val() BUG() on a word size of 0.
> nau8360 does not reach those today since it has no raw bus, but it
> seems fragile, so I would prefer to keep val_bits = 32, the size of the
> widest register.

So, neither solution is good as I read the above. val_bits == 0 seems
the worse, though.

-- 
With Best Regards,
Andy Shevchenko


