Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936234;
	b=xhCEYpI1GGpsSTQnEPk7eTV4xmfFUHF2pUTujylyiziHmAnnTvC4h0XR81iLx8KJa3PU
	 yDB5ip7PN0exSfY7TTpagGNiQRslQ+NIzcOYw5a7idAPfVCX+SQjwBBv6+Ziv+JZBNRr7
	 +QV8nDAcucV9tTexrJ5m/IeHCA7xCijGV/x9uJT5+Q3P6u2FCcrIkxwYxN5fa8DJIkQO2
	 20qgIK8NniPIOtyBT1PglcnsBUIhAGNyKU0wAHA0AA3K1US305+DbGja/JvbDNMBoB4Kb
	 W4qd4uJQHXYdzGyUcdC2rgBUJ4t7q0m/jYsGFTLRJLxd+4h4L7C7kNQF943C1wkMDSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=RJBkRrCTbTBMf4ykkfEtAKKF6O9R+BBNWJ2L0fDNzWo=;
	b=jrRCMGqzdV9Jcg2O6DfjgCkoMDVYQS0Y3R6v09A7+5gyRQgmDf0IQOE2FXirb93i6O/G
	 pnL1JffTjVfO3920xQd5nZyyaYtSXUV1KmLo08OEpBmse3bPSKqeEdf8zi2JKRGBehMVQ
	 ts7x48BctMyFMilUR2d6eMC93m5JXyof6oQyYjkCDQGlCO5FeXBPkLDH7iaFbJPsaU1mJ
	 s/a5fZKJHvfT2LK/AS249QvkiJs5nJrxH6Yv67aia514I5F+zmbR3ou4ppGqZqFe7BYhL
	 noxc0ZOmKIyQ1TJiYxUDMYillZ6dYKAFRIJGKKyWnSpvJLScs2pLVT5p5r87z+XzgwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBVShJMm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0F8606A31A;
	Thu, 10 Dec 2026 20:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBVShJMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEDCE1F0092B;
	Thu, 10 Dec 2026 20:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936233;
	bh=RJBkRrCTbTBMf4ykkfEtAKKF6O9R+BBNWJ2L0fDNzWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EBVShJMmaZlSlMfZf/SQAwKvTR7qZp+w+fOWZnaglh1lztp4cnYiO7wi641ava/42
	 FIRUSleq6+MsV73iy6AiNQNxiaPwVpFAUEHEZdw2X9uZcBGOAPvgGfTOtJNNYqckAL
	 2UcBm0bovEM5oHnkpOBIzw76GiIeuvO9VaDndUqKwF/QUdJt5GsDL2zni53IL5f93j
	 JVulY+AAz9cT3uhQHaUKF/bf7qTjH4QYCW9yL+AMSvxHi89gPidz3KBJ2sDraJpZgY
	 kJElqusoZKny9NcAixSYn9vA83MZV6A8M8Fs1bW7WvvOcBSnCLLUEXlSNt/S9YhIVU
	 /OKzT3QTkMyEQ==
From: William Breathitt Gray <wbg@kernel.org>
To: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v5 16/16] counter: rz-mtu3-cnt: use pm_runtime_resume_and_get()
Date: Thu, 10 Dec 2026 15:57:07 -0500
Message-ID: <20261210205708.289052-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209115939.3587933-17-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261209115939.3587933-17-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1655; i=wbg@kernel.org; h=from:subject; bh=N+HVJcwEUCu8S+8h7jpTwygQqbjOlB2h0KBSQtxKU/E=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNnSQgLzS6XYph7rV2i2+71aKGdnfntq97q7gR4u0rJRn PfWhYV3lLIwiHExyIopsvSan7374JKqxo8X87fBzGFlAhnCwMUpABM5W8bwV1xyL/f2Arkbu7M6 1hzsXZu759OXOAPW525+OptMdu75Pp/hv9fTmW/nrpw4fUe4yRKPv63XAzqslmkbdFycH1YZeIN 1DQcA
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 01:59:39PM +0200, Cosmin Tanislav wrote:
> pm_runtime_get_sync() may increment the runtime PM usage count even if
> the resume fails, which requires an explicit pm_runtime_put_noidle() to
> balance it.
> 
> This driver ignores the return value of pm_runtime_get_sync(), risking
> accessing device registers even if resume failed.
> 
> Replace it with pm_runtime_resume_and_get() and handle errors properly.
> 
> Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> 
> V5:
>  * no changes
> 
> V4:
>  * add Fixes tag
>  * collect Reviewed-by from Biju Das
> 
> V3:
>  * no changes
> 
> V2:
>  * no changes
> 
>  drivers/counter/rz-mtu3-cnt.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
> index 08bc463c2d7d..58ccb448bc28 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -445,7 +445,10 @@ static int rz_mtu3_count_enable_write(struct counter_device *counter,
>  		return 0;
> 
>  	if (enable) {
> -		pm_runtime_get_sync(counter->parent);
> +		ret = pm_runtime_resume_and_get(counter->parent);
> +		if (ret)
> +			return ret;
> +
>  		ret = rz_mtu3_initialize_counter(counter, count->id);
>  		if (ret < 0) {
>  			pm_runtime_put(counter->parent);
> --
> 2.56.1

Does this fix depend on one of the other patches, or can it be picked up
independent of this patchset?

William Breathitt Gray
