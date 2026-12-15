Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363327;
	b=LUr3hQe2OYcUtxt7DPthVsp0JZLco6lnO2icf7QYnSFKtLXkD0xKgC90MGpOZtnb8S8B
	 qBMCHuJoW4tolKlV3gmKAqueTuiN8ocacwT9ibqfOyoRxntDVr8/NBQBm5GaBwDGYbOu0
	 qNfyGVJOaDLHzIPrMoD/Sh0ARZOUJXYRk1GgclYrQoBbrB+eCuhyifnQ599ANwdCd9lbW
	 biWuPgaz4/xiQAgyrGTDW4qyxbNmWhn8aLnggmbKMvm7OM3CnmV0DXsY2aT/3tQkaYYju
	 +7Ptmcd/S+MYMvmQsreG3nSJDLOsbrXqYGjloHwwguxLni+HRtYocJVNnheYkEXEqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363327;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j46WtedZSZHslqKM55/2TNtPzthPMWyaq59cvTnEwWA=;
	b=vmdT7fp4ic4VV34HLrntSGkix0RJGVQ6G/fRS058XYm+cjpPF2ZuPcjrpxJotFElykZS
	 chP/26S4o2lu6yB0lKnRgTNcZJMUYfBmjMecKay9dwrG08Wzp4CpT8/w3kaT2zmhM4O/7
	 nh9+TlyIS883r1hO3nAKz2XmNoYaXlnzomxO+/N3cDqRxFasG+EqWOHxaqkfQaovC+o7l
	 Tk0pEpPCSKqdNzI0j21WuSQO0J5lqPuTI2xjTVQJPsDV53PslyoorK/nqtOk3mczxcfqN
	 TeOmPjpVGDlIfK1qTtWIpQDWNgAVfTmU+uNlwuVL9TF6Jh3Bm5qmUB709JJ+mHqpTFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yq/Nzbo/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2C9606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 19:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq/Nzbo/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C0A1F00936;
	Tue, 15 Dec 2026 19:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363327;
	bh=j46WtedZSZHslqKM55/2TNtPzthPMWyaq59cvTnEwWA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Yq/Nzbo/cgAnNVBWuh0ulv0RNP+qtc+fi0IWa86au0uer1aUIv1NpRuX4fDAvQphH
	 BG4owzasdH+HbLG/gWKv63S0+OWQ4EyBh/k2MftIQjgLGHwFRkHLJH/71Rpz7qEw5H
	 Y8S38l7sqmFH2cV31B8zCCy5aDqzgeTdAge1FS2a3SuC438bPGdvuiBZ9Av/nOR8V1
	 pz85kPfdNv4Zi3iNGC54HYb994C2WK/H256BSPo7uVMjyZKrpINoTZcyXVOl+K0yWA
	 gpM6dJH4fDpBhTzkCPwt7rtp/Xwyhpk+SUdBoboUHe74ikBbF5ndEuU5cbQ2wpkJvM
	 sK1eOihakdQow==
Date: Tue, 15 Dec 2026 19:35:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Mohammed Rayan <mohammedrah1289@gmail.com>
Cc: linux-iio@vger.kernel.org, Lorenzo Bianconi <lorenzo@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [RFC PATCH] iio: imu: st_lsm6dsx: Add ISM330DHCX 4000 dps gyro
 scale
Message-ID: <20261215193521.210f75f4@jic23-hlaptop>
In-Reply-To: <20261205212724.0ef361e2@jic23-hlaptop>
References: <20261129195658.198953-1-mohammedrah1289@gmail.com>
	<CAECerH0bCh8Td+c6+O9oOv-pO_KEgPq8eccdD6t1ZxeH92qNeQ@mail.gmail.com>
	<20261205212724.0ef361e2@jic23-hlaptop>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Sat, 5 Dec 2026 21:27:24 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Thu, 3 Dec 2026 23:16:20 +0530
> Mohammed Rayan <mohammedrah1289@gmail.com> wrote:
> 
> > On Mon, Nov 30, 2026, Mohammed Rayan wrote:  
> > > Is checking the OIS state when selecting 4000 dps sufficient for
> > > this driver, or should the range be restricted further on boards
> > > where a separate auxiliary SPI controller can enable OIS later?    
> > 
> > I ran another test on a Raspberry Pi 5 with a SmartElex ISM330DHCX
> > on I2C bus 1 at 0x6b, using the RFC backport on Ubuntu's
> > 6.8.0-1056-raspi kernel. I used a test-only debugfs hook to set and
> > read back the OIS control bits. The scale writes went through the
> > normal IIO sysfs interface.
> > 
> > With CTRL7_G=0x05 and CTRL1_OIS=0x00, selecting 4000 dps returned
> > -EBUSY in all three attempts. Each I2C trace showed a read of
> > CTRL7_G and no write to CTRL2_G. The previous 2000 dps scale was
> > preserved. With CTRL7_G=0x04, the same request succeeded in all
> > three attempts and set FS_4000.
> > 
> > This verifies the driver's primary-interface guard against real
> > register values. Auxiliary SPI was disconnected, so OIS data output,
> > auxiliary-mode rejection, and later enablement by an independent
> > controller remain untested on hardware.  
> 
> This all seems fine to me, but I haven't taken the time to understand
> the subtleties of that OIS control bit restriction.  As such I'll wait
> for Lorenzo to have time to look at this one.

Lorenzo if you get a chance, please take a look at this.

Thanks,

Jonathan

> 
> Thanks,
> 
> Jonathan
> 
> > 
> > Thanks,
> > Rayan  
> 
> 

