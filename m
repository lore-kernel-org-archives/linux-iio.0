Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037314;
	b=APDPTai/P1tZtdeTDYJvX5v5bRjBf+VWs3EHrOGWpj5MLN4jA1FiYzQCEZk8gEccmtRg
	 AFMOFtdOp2eVWG2mJhwv1qm6PTUYBiT9lHK69gqCQJKT8ouEeinZa4eA9YlbXdDwfLOAj
	 k4zxA+jLJV41vdBFcKqwCaONlr+eocg9r5ZzzK27aFpBYaNENMJY6ZZdRw+kJWaP5V3I0
	 jtNNYAhp53fwvo6DeeyvlnMRwmoNavclCaRDyaGOMgxaUnYWaUvoFYgJiL4TS5NvizEqi
	 /VdTjH5HrWhqgWZ+930gz0CdKIHu/9qwzCibAIBxshqotTFBqQPnvce05XjZuHICYyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037314;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=03Pv60wRjUgW9G/rPAqWZtUYNcTFOSJBK37HEWplslo=;
	b=avEF4IdYlV7Dd26j9t5wHIgUkzJdb9hR5O5GRLDWibXbM17dGVOPwc078yzIvxMV5JoE
	 vfEiEEt5ZNNtyIpdlqsJjWM1B5XB43ghDIxlPkD4bKR4AVp4+h/JpcAMWJwp4JBqnlDLk
	 DGHwlDyrwrV68m5I4RzM5Eg0ZIvnoIKotSmQXhweEVIChYmsgJ6US9YrENV4646oGG6Sq
	 ZnGW+GncNqlLBqHnI/F+XNuQZErIdAqSsUhAKgllbLSjAInAZjNpoEZDfje9lT+JB4ENf
	 SjeNPd6Fj5pkiJiPosGswMtW78k/zbndedJM8TWB0zQTKHNas1f0haTs94X0j8SQNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yu0YiBGQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB6C606A31A;
	Sat, 12 Dec 2026 01:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yu0YiBGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5F41F01565;
	Sat, 12 Dec 2026 01:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037313;
	bh=03Pv60wRjUgW9G/rPAqWZtUYNcTFOSJBK37HEWplslo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Yu0YiBGQJiHMyDgJA1wmP3qv4LmNNHwb8Ib+JQnXOH9AEXdr9kU0NFkf0gYd1MmB4
	 yxyQgo1z4orS40hFwhKS8lZQk2B5zy6ptQq7VSbSoRmTHySiCQdiFyxi8PaSR1W8eK
	 Pl6C05+Z7+8oJmqbUO/Lrl167hZ45ccRlZhZ300umjYd5Jf/NUjILGl4hjeSCaauqj
	 iWpuMXJoicOnC2X7O1fcZUox5z5jKOBsl0nIwzqLt7TQlCUWsmH85vEf4QvnyLOSkN
	 n5nD7JgEBYpZG4eo7SxC6foPWcFD98u+H77j+AN+zoAKIR+QQVviK9/x5rH6Y5QNaO
	 yLYdglvRRgb3w==
Date: Sat, 12 Dec 2026 01:01:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: temperature: tmp006: fix out-of-bounds read of
 sampling_frequency
Message-ID: <20261212010148.21fbd2f5@jic23-hlaptop>
In-Reply-To: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
References: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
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

On Sat, 12 Dec 2026 01:53:26 +0530
Ayush Kumar <ayushkumar2.0ds@gmail.com> wrote:

> tmp006_read_raw() takes the conversion-rate field CR (bits 11:9 of the
> configuration register, which probe reads from the chip) and uses it to
> index tmp006_freqs[], a table of five rows. The field is three bits
> wide, and the datasheet (SBOS518E, section 8.3.3) names CR settings 101,
> 110 and 111 as low-power modes, so a chip left in one of them, for
> example by firmware before the driver probed, sends a read of
> sampling_frequency past the end of the table:
> 
>   UBSAN: array-index-out-of-bounds in drivers/iio/temperature/tmp006.c:114:22
>   index 7 is out of range for type 'int [5][2]'
> 
> and sysfs reports whatever follows the table.
> 
> Return -EINVAL for a rate the table does not describe.
> 
> Found by running the driver against random register contents with
> UBSAN enabled.
> 
> Tested on Linux 6.8 with a simulated chip, with and without the fix: the
> file now fails with -EINVAL and UBSAN stays quiet. Not tested on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.
> 
> Fixes: e5a639421821 ("iio: Add tmp006 IR temperature sensor")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Other than the commit message stuff, these look correct to me.
Thanks,

Jonathan
