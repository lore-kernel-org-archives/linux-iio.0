Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986481;
	b=dFWrS9XEtsthXSJzuBV4hkmvM8Kxk5VSSTezJ03v5rXKNVkQ5aBWSIXP7/RekO8xuM3N
	 flfdEXcaLXQxB2G/7/RWr9zltEEc2FhZyD4Lk1NHnmhJL99FhsskZsO1xTO55/4liuqcD
	 aWM1LIJB0JKq/L0a9Pyu6CEcVXmyLPdeYFqdTTxwo8eOWndJS0iI5W4tB9iYswoOnr6B1
	 b+Ak6TEmay9l9P/ODxYzEjwrZX1d0YjylsljXP/75YBALR5C0gNtddiDd0XLup4lEE/sW
	 ByQ6GXiV7t6LMy4uGgkZZEv8E5pU39zPqKB2z8YmDtBMiY79/p71KUlcokfNyvmozbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986481;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GedGeyhDen7C+6ugry1asZ5nWeJYpw6t+n+9b33J5YE=;
	b=ttEcxYHvmwbwMZGNcMAlv9v4fmXOHmd5kNsxIg+DwpzMFS7Ni3MJondx6AWLTJpgSLgv
	 Z+wmQe4dBCJUhAQ8QuycBda8W5pIdpF4xP2Jv+3ztbimxIa8f/s1gspJBk/8kMDuS8eS8
	 TRyC9eXd105Pzc84vgWxxv9oVYw6M3Jdq+Y3k+m8jR4od4hlgBSCgkNq8SpmKJasoWqq3
	 I9p9L/aEMLP6PHlvXqmoeW3i5qcyWd1qyEbBRxVwBs82VspfOC9Zw0n/vI+PINMMfo4TN
	 kb8y6TxPPUPnTZWCuFWh3wLydt9HTj3CLheZSnwFxix74B4fou2qO9dUQJef5iQU3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqwF6GFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CEA606A31C;
	Sun, 29 Nov 2026 21:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqwF6GFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3731E1F00923;
	Sun, 29 Nov 2026 21:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986481;
	bh=GedGeyhDen7C+6ugry1asZ5nWeJYpw6t+n+9b33J5YE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QqwF6GFz3bAmSR94Jyl5WQNbeBwmXkb4PHy8hwwjLCnNaeJUO4qzttWyb9R/9aKeD
	 7SB0wp5suKSb7haJ7QkP1pu5jDangvj+F+PNhLglXRLjecZB3tM2e8faQ4mDETYVBF
	 MB7NrzhsCdGPTQqh58VEUYD3o633PNwt60Ce00qQDMHdXNAtoQI9RaoGeyLeAjp67E
	 Assvj7swt3IOzH6+VWD70FgJscaUdmUabTUo4tghzjBp5CfFwEtTzaGatEP3U7QOIs
	 7pCnfnNn2B/VacFhzRVG/mWdladK5ATGYiGZccrBxpVQFVPPs49ZXal6HzoaQFj3z8
	 jKfKVgn1Py88g==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:33 +0000
Subject: [PATCH 22/25] iio: humidity: hdc100x: claim direct mode before
 taking the lock in read_raw()
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-messing-fixes3323-v1-22-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1847;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UHGjXwb7z2ovvqe3Mwc1pK4Qknec1Hw5hQTw0/wF6Y=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPbCEvUm5GYachEEQ1UwEZ2w7dt4Nn7Obo3S
 Njo/Tr+/tiJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2xEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiNNND/9nOxmBpQpMe1kDZVcsFbbB8ZqGoeXHIdSLMMiM60pZ/DF
 LVimmqipB7YpLSf/6hiqiD115UNNd7IRQPdQNWEuNA/lqIbskSGA3x+sxmqpF903ExxsPX0k5xx
 cUzjZ/0NYQJsImmANqBgjsY7K6wcH72urMgTTTJODSH900y5avZExnok3jWD/nM55tUiMBf5DiY
 MogzXDbs9S+jdJqm4u8sh/pVGT1MviNq1Zbrabwm4geaVm1DtrJCVs0cukq/iJ4+s2cekKYzhBn
 +yu3v/1kAS/4BnmBBspE4Tp8fKowAh/tjVedDo5QoQpr4TQCdrWW5ue1L3cHCbF+vWgYHIbFGqn
 3g/Hgx2LRJKXf9MiOV60F9BNgQg8k3wSiFSwT+0tYUyEOL8+rULX8Mopcip5JvcMxayJYoR77fz
 l0CF35olEqasLwfw7qDlcSTYMISsVRM1FL1qjjbb6SiGxZupAjnCIiVHUVFW7i3hdpIeihfk2oU
 BYL+EoJwkTR5BN1j/9DCaQKkYAsNKAiBzWW+UqMB0GTV7hjG6Qq76GF874JfEcV5v9jWOyOPaAQ
 bFgv6o+Rk+IWK87W2aTb1in/9nERF8IGqT12jyWP50+8c/T4asFbxwPkefT1/H4p3UVuz7FdbsX
 S0g3J/ReDHUUc+wPkaYaaftUutdV4ymPK2olqKQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Prevents a fairly hard to hit deadlock.

read_raw() takes the driver's lock and then claims direct mode, which
can block on the IIO core's mode lock. The trigger handler takes the
same driver lock, and disabling the buffer holds the mode lock whilst
waiting for any running trigger handler to finish. A raw read racing
with disabling the buffer can therefore deadlock.

Claim direct mode, using IIO_DEV_ACQUIRE_DIRECT_MODE(), before taking
the lock, and take the lock separately for the heater status read,
which does not need direct mode.

Fixes: 16bf793f86b2 ("iio: humidity: hdc100x: add triggered buffer support for HDC100X")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
Found during LLM assisted preparation of a larger rework.
Note like this entire series, build tested only. I didn't actually
trigger the deadlock.
---
 drivers/iio/humidity/hdc100x.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/humidity/hdc100x.c b/drivers/iio/humidity/hdc100x.c
index a01c66c6e2e5..3123d2ae0ec0 100644
--- a/drivers/iio/humidity/hdc100x.c
+++ b/drivers/iio/humidity/hdc100x.c
@@ -197,16 +197,20 @@ static int hdc100x_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_RAW: {
 		int ret;
 
-		guard(mutex)(&data->lock);
 		if (chan->type == IIO_CURRENT) {
+			guard(mutex)(&data->lock);
+
 			*val = hdc100x_get_heater_status(data);
 			return IIO_VAL_INT;
 		}
-		if (!iio_device_claim_direct(indio_dev))
+
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
 			return -EBUSY;
 
+		guard(mutex)(&data->lock);
+
 		ret = hdc100x_get_measurement(data, chan);
-		iio_device_release_direct(indio_dev);
 		if (ret < 0)
 			return ret;
 		*val = ret;

-- 
2.56.1

