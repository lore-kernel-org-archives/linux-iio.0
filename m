Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037134;
	b=EXeR9i8JJDgRdntTuKZ4Szit5wSpTWUY3L24OH4h9iH1P65CTPzM/lrKCV4UXfsZKDuu
	 yyOZIUjIsMTaIsHCvKHplmxDpDwDQj7KIQSm60QCQyjjjoW3jXPfq3FEmGAeUaL3Am5Ow
	 fdZpXXcLXZkQcdrg8hx3E4wU1XTEz0GvHGPGcN6coJzsOhBLtwWO82ptFvTH7LKTrVdkO
	 gQVcg4Gcmma3XMbSdX0dFyzKIlfE6PaBr8tY2etZ6XmkI+S91dIE/38um+hcQcr5755Ya
	 3bGp1Es6NPjco1F0vpiHoQfjr58GaE4AB6hQljiFLu0PsYsn+ex+RqcvDWL0VaR7q0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037134;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xnQNjr/CfHRpc8VJUngKJXMWDhpNBBG4MJ/mIVL+fKo=;
	b=oL2eiO705qftKVGuaujdx8mbL2zJQkYmyPWT9DnSIR9H/UO51re099i6iVklB8T4p/zY
	 tHVxw6S1JZhB125H4fCPaB8RrkHeY8mUoPF3ERuJNuCTMpWIulTEA0rEzg7X6sE+oI/ZY
	 XMFv/Bpj4YZ64PbiLtaIJKYvuihcs1/vL/qXjmGloZeKTVaopcD4CA/YZGwpk3an7jNYc
	 QRW507/XhmKkMzV+kF03vwjY5Nz5Z27KEDavlDPhE6pPYezvbXuxdx+1Nba8fMM4OaFvG
	 Ofs1bSi6CkYgKzllACoXfIkQwoNBHJH/0LdaG7n5K88LfwaHldNFxIZd64kc2KueOqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPXNESu8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24CD606A32D;
	Sat, 12 Dec 2026 00:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPXNESu8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B631F00936;
	Sat, 12 Dec 2026 00:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037133;
	bh=xnQNjr/CfHRpc8VJUngKJXMWDhpNBBG4MJ/mIVL+fKo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PPXNESu888eNl9Gs19JxkSI2veR+CEX9a+o5bYiYSpbLd0gc6QSI2nPPl2gRANFIv
	 VNLe2AtcGEl9y2b4oNA+nYCRJZMaUf7CZ4qlMjimKX6daEEspxyhOncdQtrZtLaoXs
	 gSIiDKzjQSetfwvLxkXwShOqFy6HdXQllsxsWvcVE4wWh3wrEhwcT26Qr6fcp3QI/L
	 Uvzuh9xpiKhJ8/uh//njK3lM92ImihIGQgiT8XHQz5ajpQAPo+RMReBAwznmmbXMS+
	 5VEQLpy8h3QZ8gder22gN01qeLAE3r4JEm7AK2HWkdPejlt3s8ybU/khS8pQikaLHG
	 ZrxUTY5/+asHQ==
Date: Sat, 12 Dec 2026 00:58:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable
 at unbind
Message-ID: <20261212005847.5fd812f2@jic23-hlaptop>
In-Reply-To: <CANGTaSqdL3LzN1og7YuaSBt5AsofMSHF6GkAqg0PmaFEFvyK0g@mail.gmail.com>
References: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com>
	<axxsep5o05LiSv3S@ashevche-desk.local>
	<CANGTaSqdL3LzN1og7YuaSBt5AsofMSHF6GkAqg0PmaFEFvyK0g@mail.gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 05:26:03 +0530
AYUSH KUMAR <ayushkumar2.0ds@gmail.com> wrote:

> Resending as plain text, the earlier copy did not reach the lists.
> Sorry for the duplicate.
> 
> On Sat, Dec 12, 2026 at 03:04 AM, Andy Shevchenko wrote:
> > Same issue with the commit message.  
> 
> Will fix in v2.
> 
> > Hmm... First of all, why wasn't this a devm_pm_runtime_set_active_enabled() call?  
> 
> The driver predates that helper. I can switch to it, but on its own it
> does not fix this: its actions only disable runtime PM and mark the
> device suspended, so the actions registered before it still run with
> vdd already off.
> 
> > Okay, but why can't we simply check in ads1100_reg_disable() that we already
> > suspended and ignore that?  
> 
> I looked at that, but I could not find a check that works on both paths.
> pm_runtime_status_suspended() is also true before pm_runtime_set_active(),
> so if ads1100_setup() fails in probe, vdd would stay enabled.
> pm_runtime_suspended() is false once runtime PM is disabled, which has
> already happened by the time ads1100_reg_disable() runs at unbind. And
> ads1100_disable_continuous() would still write to a powered-down chip.
> 
> > Second point is to move setup after PM runtime establishment and wrap it in
> > runtime PM get/put calls.  
> 
> I can restructure probe that way, but as far as I can see vdd would
> still be disabled both by runtime suspend and by the devm action, so the
> device still has to be resumed before runtime PM is torn down at unbind,
> which is what this patch does. If you and Jonathan prefer the
> restructured probe, I will do that in v2.


It is annoyingly hard to safely find out if we 'were' runtime suspended
in the exit path. All sorts of horrible ordering problems show up.
End result is that drivers often do their own checks on whether they are
suspended or not so they can elide doing it again on remove.

So for the runtime pm something along the lines of what Andy suggested, but
in the runtime_resume / suspend callbacks just keep track of state then
you can skip the turn off of the regulator on exit if it is already off.

That avoids the power up approach you have and ends up a similar level
of complexity.

Jonathan


