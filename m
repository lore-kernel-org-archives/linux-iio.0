Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779737;
	b=yKlPw7Z7nitMiab7AVZ5vKc3fdAz1scxmQLhAFSfuJyJx1e+/13DkZTjotEL1nokZHbs
	 MZKZcepPHi+v9qq4S5G43ehyRrtzlfiGxZ4tiDO+Z3pRQLhKnbXObrE5QVPMQeC6yBF/x
	 3uBnpc7V6FPVNBS5NiXXV5ZaqyJWEdPO3/KmIYBnVRZPskBASH9BEd0NoHuSr4+XXAQMO
	 nco2XhkxqkMP6cQLEeLvKjf9tdRQfKu5rjOAGh6uNTQ89zUPyDlIBjzF53L+cHTbqkI80
	 9nxOvCSPo/kYUN9GqiOq1L8W275Gjy1rSsPLHXj72ocn1F51nEHqQbi6Kn4Fk++k+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779737;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qegNbnDr9WH2wL8KMu1EeBrf++Of36mqsIJLdPXa9ww=;
	b=gdN0513w5Ocu2zoNXytMXXzEIhrTGIPInqYAiJ7UkyXQ4wggvjBmBtsP1LgKNRqxe9Ym
	 Risr1g4LFDidWKTFZJzDk/L8Occz+Om726WIeh6LVr4o1bc43wRZ61+3DV4WkyhP63E0/
	 1B6zh5EZx4Mx4Ovu6mkqtVu/mCFoGhnLOZvL6mc6NDBgcvzyxAq9/kbaDXDIGhiXAeasd
	 F/h9oHqkbPb2f8uqUBfMNQS1xl4Ehz5QW+RNp/LLnxLRQhirdwwXHAvC/6RGN+rSyjhcc
	 /T+O7qswPFi3BQ2U7iKYKfwCsuEwe15gKhj2y6l8twfwx2IbAiT+6NJNxBe4Bl/qdWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZT9KJV6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B26606A31A;
	Sun, 20 Dec 2026 15:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZT9KJV6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273321F000D9;
	Sun, 20 Dec 2026 15:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779737;
	bh=qegNbnDr9WH2wL8KMu1EeBrf++Of36mqsIJLdPXa9ww=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZT9KJV6K4Ml6dipStTlHydkBkaoHjVAL/N8D7Paa7+o/L4lqLeIpiDFx/RO0CN7WL
	 jWJxzMHCZDrmAbXZeTzFeC6HMX2RgtHjrcbnjQ/aWYT3wB1drgrFTDu3ITxR7khHTB
	 ToRlGndjAj8xrk8JQN9ySqN06yza3hnMOC3REMj7f/c6Xc8Oah5HzH8uHrieNGAXZj
	 t4vTDw+Dy+X2EjGsYSHsuHS3H3UqUTjbRtxr5/MHdkXLuyQZspcbKFt60zmp9IokkB
	 fQHBA7WyIAr753dQzT+4iQhRpCuTm5CFhI8C7tLxO6L0WL5u29zEt65HFd78d7U/ZW
	 5lVWkjUCv8vNw==
Date: Sun, 20 Dec 2026 15:15:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, Zhiyong Tao
 <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 3/4] iio: adc: mt6577_auxadc: convert driver to modern
 APIs
Message-ID: <20261220151525.30f92d68@jic23-hlaptop>
In-Reply-To: <20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
	<20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com>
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

On Sat, 19 Dec 2026 17:04:59 +0200
Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wrote:

> From: Roman Vivchar <rva333@protonmail.com>
> 
> This driver already partially uses devm_* APIs, except the mutex, which
> is initialized with mutex_init() and never destroyed. Replace it with
> devm_mutex_init for additional debugging features. Also replace manual
> locking with guard() macro to get rid of goto and return error in-place.
> Finally, replace &pdev->dev boilerplate with local 'dev' variable.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

There seem to be several different types of change in here.
Generally for that we would break them up into individual patches with
one per type of change.

Here that would be one for the guard() usage + refactoring that enables
and one for the local variable dev.  Fine to role the devm_mutex_init()
into that second one to reduce churn.

Other than that, looks good to me.

Jonathan



