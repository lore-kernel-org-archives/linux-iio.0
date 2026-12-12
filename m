Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110226;
	b=xXdFk5fkQQcF5rl9r5GA28MwATFNgi0ToKrT/IgorfEC4+CeRFWe7p50G3A+LXZDdbYJ
	 ETE1yoW8dwH0ikdwZe6tBC7sfTAQheh6FpNeShmDRimniXd7wFUY/wr23zbQgd/DMnpiX
	 BjWr4n8gDeOGC8PmmYlAPKp/qoHtSaVXk7gNcw+Z094FrfekcKJmymkQtzlZlkOv+cAwd
	 4/sVK0WO3FaCZawLP2Q9HU68OCki53BsbSB50AOMzIgVAvhybjpL06jW6WxMjEXaXUZXM
	 NHXyRlyZJgzJd6scSLtgDDd302k1gujnIGHirAKHWmDBDQLnYx8fghk3exPdef/0nzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110226;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=YjzjJJKkL1/AoPVJUvUsspd1hvWIj9pcUqJzF/DzhsA=;
	b=LSl2libSNmtYszc2SNHRcRHANtaS3ynOmS0hf14UBLg1c8cVIpmAAz3++lejyWdTtGds
	 cMtcXgO/T0K66L8iy/GCBcDEIbASLRf7/V9JYq+foXzH1LDPl1RFYpEpaJtDjIEL+GlZQ
	 MmxgjU2gvzJvgyNP01UNrmd25BU0vp1vJNcwmiAycY6r04eiv+u3cORzc87e260wzAAyO
	 y/IJi4Xd8V4yesn2K2yRt3wNY/uH/QJtXbIAGCCFQM/0VPbiduZjqNUofo/fkK0oHFn9J
	 Nn7b/5d4dLJ5eLRuqzEpVt+T76WrUPViDsjZTLF68FxrsRCgr9/u2REV49md4hbopnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mXFJSHw9;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E5F606A31A;
	Sat, 12 Dec 2026 21:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mXFJSHw9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797110226; x=1828646226;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YjzjJJKkL1/AoPVJUvUsspd1hvWIj9pcUqJzF/DzhsA=;
  b=mXFJSHw918zIe8W87bT7ZktM1v0OWnrwmgVlLd9kI01oFOvjHG8p73Yi
   R5Xs5dewuBUDhhwShIPdG4DjbCTnIpq446+zM2k2wbvjvvqYlHH+msSw0
   u6EQYpbsXEqRc9NOHrbqAbbPgmjTcylQDuYpOXy4wvSqRywbR4iBHyhtb
   P/Kav/FKXJkV/9AQNbn9QF+kMt6+FOGP6FJk4ymoeat0yKXYAoViU8r60
   b7eUR+fwPYpYD7GZ6cuJk9PQCN0oMwRFT3S0eoej3c8eYzTYNdn1BtMdS
   i0EfkBhftiblVyNp+oJOawHDwCC/mmHfylR/fGXZUvu8HnwYOlOwPRik6
   g==;
X-CSE-ConnectionGUID: 5t9/lLmLREOuRuseP3JmpQ==
X-CSE-MsgGUID: II7cVGxkTLGwebsS6jEsBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6158206"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6158206"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:17:05 -0800
X-CSE-ConnectionGUID: EialUTq9QMegGuFAI4AwoA==
X-CSE-MsgGUID: eD/jtcztSLqKeFNphbvdIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="7721257"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:17:03 -0800
Date: Sat, 12 Dec 2026 23:17:00 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: haibo.chen@nxp.com, linux-iio@vger.kernel.org, jic23@kernel.org,
	dlechner@baylibre.com, linux-kernel@vger.kernel.org,
	nuno.sa@analog.com, andy@kernel.org, stable@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH v2] iio: adc: vf610: initialize completion before
 request_irq()
Message-ID: <ax25zFWR51d5siGJ@ashevche-desk.local>
References: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b188-v2-v2-1-93da167e98b3@stu.pku.edu.cn>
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
In-Reply-To: <20261212-b188-v2-v2-1-93da167e98b3@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 09:53:55PM +0800, Yuanfu Xie wrote:
> vf610_adc_probe() calls devm_request_irq() at
> drivers/iio/adc/vf610_adc.c:849 and only calls
> init_completion(&info->completion) at :880.  The interrupt is requested
> without IRQF_NO_AUTOEN and without IRQF_SHARED, so __setup_irq() installs
> the action and starts the line inside the call; vf610_adc_isr() can
> therefore run as soon as devm_request_irq() returns, before the completion
> exists.  The window is longer than a handful of instructions: it spans
> devm_clk_get_enabled() at :855, devm_regulator_get() at :859,
> regulator_enable() at :863, devm_add_action_or_reset() at :867,
> regulator_get_voltage() at :871 and the device-property reads at :873 and
> :876.  The clock and regulator calls take mutexes and can sleep; the devm
> calls allocate with GFP_KERNEL.
> 
> info lives in the private area of devm_iio_device_alloc(), which is
> kzalloc()ed, so until init_completion() runs info->completion is all
> zeros.  In the ISR, when HS.COCO0 reads as set and iio_buffer_enabled()
> is false (currentmode is still zero at this point), the else branch calls
> complete() on that zeroed completion.  complete() takes x->wait.lock and
> calls swake_up_locked(); with task_list.next zero, list_empty() reports
> the list as non-empty and list_first_entry() yields NULL -
> offsetof(struct swait_queue, task_list), 0xfffffffffffffff8, which
> try_to_wake_up() then reads.
> 
> With lockdep the zeroed spinlock is reported first as "trying to register
> non-static key", followed by:
> 
>   BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>   Read of size 8 at addr fffffffffffffff8 by task swapper/1/0
>   Call Trace:
>   <IRQ>
>   kasan_report+0x96/0xd0
>   complete+0x5f/0xe0
>   vf610_adc_isr+0x184/0x1b0 [vf610_adc]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   ...
>   </IRQ>
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Without debug options the same read faults: 0xfffffffffffffff8 is a
> canonical address with no mapping, and on x86 the Oops in interrupt
> context becomes a panic.
> 
> Move init_completion() to just before devm_request_irq(), so the
> completion is usable before the handler can run.  init_completion() reads
> no probe state and fails never, so the error paths between the two old
> positions are unaffected.
> 
> An interrupt that arrives after init_completion() but before the
> calibration starts can complete the completion early, and the calibration
> wait would then consume that stale completion and stop waiting before
> calibration finishes.  Reinitialize the completion in
> vf610_adc_calibration() before enabling the calibration interrupt.

The commit message is way too big. Have you read my previous reply to you?

-- 
With Best Regards,
Andy Shevchenko


