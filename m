Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378489;
	b=ZgeCpd/+VmldB5GKNQs+JVOOr+hmLZNxxyxf/HLWTq48QfkxGwaL7rYBZtKmpdYOPDhq
	 I2LJURozcu1+OKzBfXzg7FA6u4F4xSlHjS1L4nCX70+IG9+eDoHPT6BC1oU/JkYkHUdZ6
	 HVLKLzDBHjh0XczAmzZ5BwUpVCiWoZeIz2nCSv8elWwE5bKB71ZAufhM75ekioypKeIue
	 Ru87/kdmyrf+RwNjVnjnqAnrJMI/Z1uj0p0gSf3DNNdWp/C93uwRzZswj/Fpzxdswviss
	 d9Mfic/T4U0tWQ5KYbnA5MiosFk5DFUdKPrfRQlhVp0KjXqgthckty5IXhQ4Vnl4weg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378489;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G8fvQINNirnf3KQ4/p2UTCC40BE+jLVixHHMgadb6As=;
	b=3IkITdFhYVgeqqDhIycs4gqNAV/P58EKIdrn6XSykzVzpV1Yp17eUVSQAYHbia+ADOIA
	 0KHfJNO9xzE05CCbHLN2veiQLgunP7Ks7qPwuI+y3mj3MYocIuiBo0ouA8ZDYhUsETgPl
	 5l3CiC71pZoipEe8eWtb9nLwSWJXYUntkD8kzYVY0iAMzmKlO2SmCknnJAd06+1r80CEC
	 MBWY1TgwKU4EHL+YXGpz6mRa2GCJKnG695+5pcb7NBjNd36cEWHcyOZx9LfCg6tWU8a0v
	 IjrhpEGQbCj4Q7pY1uh1pSu3eqbv123BU+nf3nmSZC42R/F/I/XFN5kww9tfSAgNvQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UtP3px/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE8B606A322;
	Fri,  4 Dec 2026 10:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtP3px/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D02E1F000C2;
	Fri,  4 Dec 2026 10:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796378488;
	bh=G8fvQINNirnf3KQ4/p2UTCC40BE+jLVixHHMgadb6As=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UtP3px/MzW3j1W9ZzV7Y/VS3ACCgtdCO+NLQfq93ta6OoPmCtT3Xq+pT12mEj13rc
	 dJNQL3YFIFgII3FGGBLvjfJTqFAohx29SsejnqDs/s1b1keIQN9LuQW4JUuFvKNQaT
	 zASonUobC8hrjbHxbZ5oMAy5pcFs0KqOJu4ZAO3sPkJI522dM3UQla0FAYvTLPstja
	 Ax0suoBfzhdGDJL8rL4n+Mnr+GKrD4VUIPHbyP/MLutFTsb5zB2RbwXpl812gkwi7E
	 VksXz3VASr9i36LD31RyCqRNSrx2F7r7NNwX3FFYifznEKzFAxduiFUw5VwUhDssqL
	 5rv96EmhEe3rQ==
Message-ID: <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
Date: Fri, 4 Dec 2026 11:01:21 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>,
 David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Mark Brown <broonie@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
 linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
 <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
 <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01-Dec-26 18:09, Muchamad Coirul Anwar wrote:
> On Mon, 30 Nov 2026 at 18:42, Joshua Crofts <crofts@kernel.org> wrote:
>>
>> On 09-Nov-26 16:57, Muchamad Coirul Anwar wrote:
>> >  create mode 100644 drivers/iio/position/as5600.rs
>> >  create mode 100644 rust/kernel/iio.rs
>>
>> How about adding entries to MAINTAINERS for the driver and for the abstraction?
>> Would be good for you to get Cc'd on Rust related stuff for IIO.
> 
> Hi Joshua,
> 
> That sounds interesting, and I am available to maintain the Rust IIO
> abstractions and the AS5600 driver, though I am not sure where to add
> them in MAINTAINERS.
> 
> What do the other IIO maintainers think? Maybe they could give some
> guidance on whether these entries should go under the existing IIO entry
> or a separate [RUST] section, and whether I should list myself as M: or
> R:.

For the bindings and Rust drivers I'd do something like (only a suggestion):

diff --git a/MAINTAINERS b/MAINTAINERS
index 02015eaec312..9f4f09dff554 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12983,6 +12983,12 @@ S:     Maintained
 F:     Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
 F:     drivers/iio/multiplexer/iio-mux.c

+IIO RUST SUPPORT
+M:     Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
+S:     Maintained
+F:     drivers/iio/*/*.rs
+F:     rust/kernel/iio.rs
+
 IIO SCMI BASED DRIVER
 M:     Jyoti Bhayana <jbhayana@google.com>
 L:     linux-iio@vger.kernel.org
@@ -13007,6 +13013,7 @@ F:      drivers/iio/
 F:     drivers/staging/iio/
 F:     include/dt-bindings/iio/
 F:     include/linux/iio/
+F:     rust/kernel/iio.rs
 F:     tools/iio/

Shame I don't know Rust, I'd offer to help with maintaining/reviewing this!

-- 
Kind regards,
Joshua Crofts
