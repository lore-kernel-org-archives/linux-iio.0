Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733850;
	b=xeM25Wmc8kFRGVgr6FBTzbOGsSW8n8+2ENRihG5HneRrNSqFEylOwGRizqtrm2GIiZ2j
	 nFs8NISOf93wxTlLp2wi6Pti7jQvdJ79C6wBs3APHuRka2ZGeBexlYf2Gjw8VjzjQX3GB
	 EcjzVtTJ5J3yFAZxfJjlCOeQClHrbFwrpZ61PgxKOlFuTOi7Wni60iPSi7Wrzb8DqmpK1
	 THrmLAcDwvN3ThEobyteVFjjHCiPnDrM/wR/fpfhDcfnL1z9CGqgQE6ZwC5eYcimimmQ6
	 Sc8ya1cL9mZhC0M8hVOrWbS8I8X7aqOQwcGbFi+UGgNqit9Oi7Yk59MmynyZMd/1Dzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733850;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UnyW2wMMVbmyfotXhq6WBHochZQXf0sSPUP0lXIi/7o=;
	b=B+ooYBel6nmJKFHfvQ7BbkVFGIMOdpdH8Nm9B3vjXMVeMBFzarp8oOoBsWWiZuiwAmzU
	 1aa8KmNio1yR1/vNov9dsGztyQGL4WV1W4Ng2GqAscspFIIDfRg3ColZhPDXi6IDE7Z7L
	 6uTbQGf+YP6mgi3yLy/kJZenLxo36B3asPPWb9wT1QKUmSUfOBxO69eAuipaHsAf+CeAh
	 TlP/soR0N4O1qFu16G8uaJvROEQZyeGpU0VegP0Vvq2Gvb8eDc+f+/Wj3ZPMVfcavHi4T
	 JCs/QWIy2ykbUmj44QzuwxfWsN17vVAcmbMy46NrHfhGLxeEtHalBPPLGIk+c8v3P1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRMa6eDh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFD4606A683;
	Thu, 31 Dec 2026 16:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRMa6eDh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DFE01F000C4;
	Thu, 31 Dec 2026 16:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733850;
	bh=UnyW2wMMVbmyfotXhq6WBHochZQXf0sSPUP0lXIi/7o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XRMa6eDhq6JGsUJZqHobgv+Sd/eXLQzGywJ02ykfK3Ge+YviuUD4qS8WlAzsL1RFu
	 oWkUZrCUETyXNZuSkl//Y89DdHdAbl5cgdSoj1xcFZZNuKT1R7EZEqzMBcGarsfqiU
	 3UYWM/pexN53zhkTJBmWeUJHPIBI3wmgOSEcBDizstpn8aRpOBEM8riVNlG17K0qRu
	 Iiiy3onHNcsSzk6OlpZzcIF0Rm2pQayTK1RQzgfzEl8+HzG7Qh6+Lw0FV7RsSFrDJk
	 zc0zKXX7rkN/eGBUdZTbtPADKe8rmnOMEqIKKome+7PZbVobokn8ql54yjBZeg8HDN
	 l4C8n1w+mbxhw==
Date: Thu, 31 Dec 2026 16:17:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Gabriel Rondon <grondon@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Maxwell Doose
 <m32285159@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, Stepan Ionichev <sozdayvek@gmail.com>, Yash
 Suthar <yashsuthar983@gmail.com>
Subject: Re: [PATCH v5 3/3] iio: accel: bmc150: use guard(mutex) for mutex
 handling
Message-ID: <20261231161724.546a2f64@jic23-hlaptop>
In-Reply-To: <20261230092048.59286-4-grondon@gmail.com>
References: <20261230092048.59286-1-grondon@gmail.com>
	<20261230092048.59286-4-grondon@gmail.com>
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

On Wed, 30 Dec 2026 06:20:48 -0300
Gabriel Rondon <grondon@gmail.com> wrote:

> Replace manual mutex_lock()/mutex_unlock() pairs with guard(mutex) from
> cleanup.h in the functions where the critical section covers the whole
> function body. This simplifies the error paths by removing the explicit
> unlock calls before returning.
> 
> bmc150_accel_trigger_handler() is left untouched, as its lock scope is
> expected to change with the DMA-safety rework of the scan buffer. The
> remaining open-coded sites either cover part of a function or unlock
> through a goto label, and can be converted separately.
> 
> Reviewed-by: Stepan Ionichev <sozdayvek@gmail.com>
> Signed-off-by: Gabriel Rondon <grondon@gmail.com>
See sashiko. Seems there are a few more to do:
https://sashiko.dev/#/patchset/20261230092048.59286-1-grondon%40gmail.com

