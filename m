Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039243;
	b=fpkP9n2yWAA4ZY2tJW3icG7yEjTfvoEQ75L+S8Tz0QeN0Guo01svtgGDgVVUNWC9cUpy
	 dmQ/SgXEdaUhuWRZ1fPBfKseDdZ47YLz/3vHqmHsQP3x4+s2Ey5WtpkkysAac8XLkZpdB
	 hixZh4wOjfKP/Oh61q9F4hnbbztOswqETydc6QqlX0pembGm3T5ZAvZWQsXr61cNZGuaB
	 strarbqCEmMJUXQ+yDrlwl6he+0v7gSav8Y0hvOItk1Dn3kcXe7RpjDRt3Kpjrx+IOPkw
	 hXpqaJkwq9e3L1l1m1ODgAunj/2ZjrK4gFqxo922nzO+XKF6/0yAhSQ7Cgbbo1nmVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=/vFFLxAE4k5PAOs48nzOjpKGQ3F89CslZgOu0pX5Hpg=;
	b=o7ZKQPZJIa2pJEIojCeg0dDNesNQaFDZltzIHa1mlR6TuY82zGhUFrW0bDYj63QfYZJU
	 7KmCYqv090TXkdZYzmVQo7X0CZ0ssEmUvtUG25I+ZZ0CpF3RIGkjZHiqnyQ8TXgrJWKjP
	 5rh7/m+VomxrIYpeRXLUsaN3inkkDnUiOtF/mcYCWgh8TeqpnKEIdW0lrfSphNUQwK9qC
	 bnZAIB+5M86jyKnGV/5sfBJmtq4dygFLq3m2siVqPpX9NidBHfwH9W+oZ9c6931FQyaeC
	 7pTmDUdViVWV2EKi8dqGs0Bpya8SQssazwB3Ds7lM4QYcqOjQRuMoA4tlMemeBIj7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMVvRQjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E4A606A681;
	Wed, 23 Dec 2026 15:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMVvRQjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A361F000E7;
	Wed, 23 Dec 2026 15:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039243;
	bh=/vFFLxAE4k5PAOs48nzOjpKGQ3F89CslZgOu0pX5Hpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iMVvRQjvznceKNa0rtxcDN/VbAhYPDH26gydBSEfqBPAfHIsBZ4LWcHQHMn6DUjsE
	 p+Fy6MsqAmfDkXtT46C4JYCs6x4kf7WhZdo1sEKFqCLG5RHlM2O43Y+LISFhn09Cl4
	 lOsJwIFFlY+AvopSJoSm9NZ5xFAio1QfmrjTljLjm4v7ZXmnf6U3DsqD/Wsz9ZnEeM
	 Qsf4bAsLGRP+Lx3g2E0eLxVEQZMC9Vxhb1U7fGDrh+XSZViKiBCUoDyEObsYOJyRjh
	 crxV0GdO0bMB/Lg6ZJO455chqut6twQWchsxwQyqZ95/6mOJQomgcIB/tM6CQ/yIjX
	 6uvvZZgwxUsyg==
From: William Breathitt Gray <wbg@kernel.org>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: William Breathitt Gray <wbg@kernel.org>,
	"linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: Re: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM handling
Date: Wed, 23 Dec 2026 10:20:37 -0500
Message-ID: <20261223152038.904870-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <TYYPR01MB6603964C7D44522DEFD8F471865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <TYYPR01MB6603964C7D44522DEFD8F471865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8257; i=wbg@kernel.org; h=from:subject; bh=08BRNWPUVPWS8s2lGF3C1mnywXyXmuRPdkrkQ/4S+Uk=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNnazzrTS5Kn55x9dPvkveOyYu+UNrUePnRwe6jPnvqmu 1cWXdzZ11HKwiDGxSArpsjSa3727oNLqho/XszfBjOHlQlkCAMXpwBMJEuW4X9Kx9KcMmXJBXp7 f0x4piv6ka++PFpNsOJxTvWBaPdXLB2MDDtP21fF+IfMuLChcoN6774bd78YXV5Q0W6y6iy32sb kmYwA
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 03:56:30PM +0000, Biju Das wrote:
> 
> 
> > -----Original Message-----
> > From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > Sent: 15 December 2026 15:52
> > To: Biju Das <biju.das.jz@bp.renesas.com>; William Breathitt Gray <wbg@kernel.org>
> > Cc: linux-iio@vger.kernel.org; linux-kernel@vger.kernel.org; linux-renesas-soc@vger.kernel.org
> > Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM handling
> >
> > > -----Original Message-----
> > > From: Biju Das <biju.das.jz@bp.renesas.com>
> > > Sent: Tuesday, December 15, 2026 5:45 PM
> > > To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>;
> > > William Breathitt Gray <wbg@kernel.org>
> > > Cc: linux-iio@vger.kernel.org; linux-kernel@vger.kernel.org;
> > > linux-renesas-soc@vger.kernel.org
> > > Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual
> > > runtime PM handling
> > >
> > > Hi Cosmin,
> > >
> > > > -----Original Message-----
> > > > From: Cosmin-Gabriel Tanislav
> > > > <cosmin-gabriel.tanislav.xa@renesas.com>
> > > > Sent: 15 December 2026 15:35
> > > > Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual
> > > > runtime PM handling
> > > >
> > > > > From: Biju Das <biju.das.jz@bp.renesas.com>
> > > > > Sent: Tuesday, December 15, 2026 5:03 PM
> > > > >
> > > > > Hi Cosmin,
> > > > >
> > > >
> > > > Hi Biju, thank you for the review.
> > > >
> > > > > > -----Original Message-----
> > > > > > From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > > > > > Sent: 15 December 2026 14:17
> > > > > > Subject: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual
> > > > > > runtime PM handling
> > > > > >
> > > > > > The clock is already managed by the CPG power domain attached to
> > > > > > the parent device for all supported SoCs.
> > > > > >
> > > > > > When runtime PM is enabled on the parent device,
> > > > > > __device_attach() temporarily resumes the parent for the
> > > > > > duration of the child's probe and drops the runtime PM reference
> > > > > > afterwards. Runtime PM usage by the child device also
> > > > keeps the parent device active.
> > > > > >
> > > > > > As a result, explicit runtime PM handling in the counter driver is not necessary. Remove
> > it.
> > > > > >
> > > > > > Signed-off-by: Cosmin Tanislav
> > > > > > <cosmin-gabriel.tanislav.xa@renesas.com>
> > > > > > Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> > > > > > ---
> > > > > >
> > > > > > V6:
> > > > > >  * no changes
> > > > > >
> > > > > > V5:
> > > > > >  * adapt to the new unbind patch
> > > > > >
> > > > > > V4:
> > > > > >  * collect Reviewed-by from Biju Das
> > > > > >
> > > > > > V3:
> > > > > >  * no changes
> > > > > >
> > > > > > V2:
> > > > > >  * remove struct rz_mtu3_cnt::clk documentation
> > > > > >  * remove clk.h include
> > > > > >
> > > > > >  drivers/counter/rz-mtu3-cnt.c | 46
> > > > > > +++--------------------------------
> > > > > >  1 file changed, 4 insertions(+), 42 deletions(-)
> > > > > >
> > > > > > diff --git a/drivers/counter/rz-mtu3-cnt.c
> > > > > > b/drivers/counter/rz-mtu3-cnt.c index
> > > > > > 5df777a38a72..2a5e3bf6ceb9 100644
> > > > > > --- a/drivers/counter/rz-mtu3-cnt.c
> > > > > > +++ b/drivers/counter/rz-mtu3-cnt.c
> > > > > > @@ -6,7 +6,6 @@
> > > > > >   */
> > > > > >
> > > > > >  #include <linux/bitfield.h>
> > > > > > -#include <linux/clk.h>
> > > > > >  #include <linux/counter.h>
> > > > > >  #include <linux/mfd/rz-mtu3.h>
> > > > > >  #include <linux/module.h>
> > > > > > @@ -76,7 +75,6 @@
> > > > > >  /**
> > > > > >   * struct rz_mtu3_cnt - MTU3 counter private data
> > > > > >   *
> > > > > > - * @clk: MTU3 module clock
> > > > > >   * @lock: Lock to prevent concurrent access for ceiling and count
> > > > > >   * @ch: HW channels for the counters
> > > > > >   * @count_is_enabled: Enabled state of Counter value channel @@ -84,7 +82,6 @@
> > > > > >   * @mtu_32bit_max: Cache for 32-bit counters
> > > > > >   */
> > > > > >  struct rz_mtu3_cnt {
> > > > > > -	struct clk *clk;
> > > > > >  	struct mutex lock;
> > > > > >  	struct rz_mtu3_channel *ch;
> > > > > >  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> > > > > > @@ -859,34 +856,11 @@ static struct counter_comp rz_mtu3_device_ext[] = {
> > > > > >  				 rz_mtu3_ext_input_phase_clock_select_enum),
> > > > > >  };
> > > > > >
> > > > > > -static int rz_mtu3_cnt_pm_runtime_suspend(struct device *dev) -{
> > > > > > -	struct clk *const clk = dev_get_drvdata(dev);
> > > > > > -
> > > > > > -	clk_disable_unprepare(clk);
> > > > > > -
> > > > > > -	return 0;
> > > > > > -}
> > > > > > -
> > > > > > -static int rz_mtu3_cnt_pm_runtime_resume(struct device *dev) -{
> > > > > > -	struct clk *const clk = dev_get_drvdata(dev);
> > > > > > -
> > > > > > -	clk_prepare_enable(clk);
> > > > >
> > > > > This never check return value, so any register access during
> > > > > Failure will lead to external abort.
> > > > >
> > > > > So
> > > > >
> > > > > Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter
> > > > > driver")
> > > > >
> > > >
> > > > This is a commit which we really do not want to reach stable because
> > > > it depends on the runtime PM behavior being enabled in the MFD
> > > > driver and will silently break the driver if applied without the MFD driver changes, see
> > 3570928befa8 ("mfd: rz-mtu3: Enable runtime PM") in next-20261214.
> > > >
> > > > I left Fixes: out intentionally to avoid it being picked up by stable.
> > > >
> > > > > After this patch, still the driver is still using
> > > > > pm_runtime_get_sync() up to next fixes tag in patch#19.
> > > > > If this API fails, any register access will lead to kernel crash.
> > > > >
> > > > > Not sure, Maybe move patch#19 to here so that all the fixes patches together??
> > > > >
> > > >
> > > > If we move pm_runtime_resume_and_get() conversion earlier, we will
> > > > have to adjust it to cover all the runtime PM calls. Then the
> > > > following patches will remove all these additional converted runtime PM calls when
> > implementing caching.
> > > >
> > > > It is less diff churn to only convert it after we've implemented
> > > > caching which removes most of the runtime PM calls.
> > > >
> > > > It is too much code to change for a theoretical failure point.
> > > >
> > > > Runtime PM calls for our SoCs end up in the CPG power domain.
> > > >
> > > > For RZ/T2H, the PM domain implementation cannot fail.
> > > >
> > > > For RZ/G2L-based SoCs, it can only fail if
> > > > rzg2l_mod_clock_endisable_helper()'s CLK_MON read doesn't see the clock enabled.
> > > >
> > > > If that happens, then there's something wrong with our clock
> > > > implementation and it would affect other drivers too.
> > > >
> > > > Either way, until commit 80dc3ff40fb7 ("PM: clk: Report clock enable
> > > > failures from
> > > > pm_clk_resume()") in linux-next, runtime PM clock errors weren't even reported to the caller.
> > > >
> > > > So this does not need any backporting realistically.
> > > >
> > > > Let me know if this addresses your concerns.
> > >
> > > Normally fixes tag should be in the starting of series. In this series it is at the last.
> > > How patch#19 can be backported to stable? That is the reason for suggestion.
> > >
> >
> > The Fixes: tag on patch 19 was added in V4 at your request. It only documents where the unchecked
> > pm_runtime_get_sync() calls come from, there is no Cc: stable, and, as explained above, there is
> > no reason to backport it.
> >
> > If a new version of the series is needed, I can drop it then if you want.
> 
> No need I guess, William can remove it while applying.
> 
> Cheers,
> Biju

Cosmin,

I can remove the Patch 19 Fixes tag while applying, assuming we have no
additional revisions of this patchset; otherwise, drop it in the v7
submission.

I'll wait for Biju's review of the other Fixes patches at the beginning
of this patchset, and then pick them up as a subset so we can start
slimming down this submission.

William Breathitt Gray
