Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986466;
	b=uFnRd/V2DAv39vUPosCuA1Z+g9j6aTp7PdfSXCSCbh78hVAbWKSYw7KlJ9hFtGyTp9u4
	 H6a/9YEdCJIK9cQ3+na+hrzA8CNFQIjvN6VmoYy7aPSdBf1cnPwBuY4bXfgZZePwNNgJW
	 49QyMBUMM80a6K+P30WOeLxIYn1kHHhLTTmuo1h5OnYL6CL0gGNaHBOVrcYmd7nMmX34s
	 XIDOhLYToCtnIOYRr5cKEpNyy893j88fjFlU2s/a7P6p+WPQkc8obJytKMCVaf14qahlA
	 oXBq2qquz8CEGf/bVLl3tBVPLJ5NzZnGRR881TN7x5o+QFgau6va6ChGHMiYLRzUQbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986466;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZC0v5/fSqfAaRrh9pbNePInlo6VuK0F6RTuZf70h2q0=;
	b=YAeFTXpB3FIDIowx2q8obXnlBknzP6qcsG+VSEkPpwhZRsZCEd1N9Ya7W45Y2BLTfbrC
	 sbjAiEsqF2liVbpCcnW6yY1My1ZRYEAFC8Rk7ct3iSV3bZhtu6La3xLeTaCeocgSU/dFx
	 dEzcXkk2cBLcJ+b3UtToNrA0RxJY7s06iOC5xtSKKAWRQa1H+IYA7yvL5YmQ/9otkjdPF
	 btrG35A03fedRxTnr3P4NXo1EHvC0i9iFX8vuQLxKOBUH6M7DbqjtdTHneMtaJWF4t5wI
	 FzTCIUFVYU2lo4E79qdF1J/bLi+9TAtqD40/Gb+LrJawyA+xS0HxGPy87G/tgMgdlow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJCtjG1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BD3606A325
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJCtjG1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CDF31F00896;
	Sun, 29 Nov 2026 21:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986466;
	bh=ZC0v5/fSqfAaRrh9pbNePInlo6VuK0F6RTuZf70h2q0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HJCtjG1D6GUsn50qA2EAg2kfFy1w2wvjsKBY2VwBKDXskBskCqzzqeZp+YyD0oiFd
	 ByGWAdAcj3imrUTw7zigZFuFr9Ij7IJENcgp+66HjtEGpacq+PCZOaVTYoxX+sAsYm
	 3NCdwvu8mPmWR5UwVGjwIpEhLZk+aeU5XCMeY9+6Vaor04wbJme3dpgR4sf+WEOTPp
	 iEHFSMx7OtlN0TmNf5wowuqVBk5HCer72T7Vcj/X/ZnA2HzWmGzJT/Rat2qe36d1gb
	 +1f6rkWhYWtd6vvJT/ZsY1JJbsTYfkZyULSgHyye+mYzPCXFQNswhSMgdmMlVYw9v8
	 fpmeb3hHX4HPA==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:27 +0000
Subject: [PATCH 16/25] iio: pressure: rohm-bm1390: only return IRQ_NONE if
 data ready is not set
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
Message-Id: <20261129-messing-fixes3323-v1-16-f01aa73aa628@oss.qualcomm.com>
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
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2753;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=UfDg7rlgV2La0tjcnjh0/ISmXpn9YW0Hqq/UUcNAhgw=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPb0DCrXIUhPHiQ99Odv597aXBi3LrRDYyds
 FPMRzAWOASJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2xEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiD2hD/41Y8JVgmIULqAS6Y+0Vbak747413jgWL4Ehyq2wHc4I5o
 ss3zPkSwnb6pFDGY5dyx7JlfZ0pZWNZddjeNlMZprlVcNJAtdZGcS4HMQbsQJE9TtMSwLrGvZor
 vwIESLlecQiYjWZN3tH5lS0JS1iZSqg7J6kxWJB9usjocK9Pznrzo8q9qsWHCRt8uAA3bVxRjMf
 ziA3g28/625FEM0ce5rA5VXKvyC3Ar6XRdDQRQhtbeX9fWY4rWDMRBLL8Ztr+uW5/cpT/OmQMoj
 31TNjlbvLpjmyqbHNoSCy6ZlevgvlZZi4m0qjk7ENhR+SF77m8AOZ3KfXI2NoRYxOzVaQNXW5kN
 P7eTHcdKOK+Tv47+BA/64RhMqDj7Z0jIlBF1CfH9Ju9PeQjr0Ci5TjvcQLO46mKx2s7GlaTMGkz
 6usYnmcKJNSKQocD5IiHXYYqNi2vc53UqEr7Z+ZyDkSdu1i2EVzFzLixFPzUFk6WEW3p/jAmJHu
 Vt3sgEAB6Va9nlUDlq3ePWb0dAiMpazYT/DjoI5PRn6oWSEu4QyVFUdQ54wIKPZH5fzKKLuGsT3
 TzQ1tmM7Fd1EERmIS8T04FY9Bx0cSHLPMv8HJzTzQ2qpUiBTVEquxbXfFGijUfsVgC2/O3Z3vAt
 CkxLcXDWiNQ3Rl9RTXvQ/a+btPTc2aLmqxXn9ow==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

bm1390_handle_trigger() returns false both when the status register
shows that data ready is not set and when reading the status or the
pressure fails. bm1390_trigger_handler() then always calls
iio_trigger_notify_done() but returns IRQ_RETVAL() of that result, so a
read error is reported as IRQ_NONE even though the trigger was handled
and notified.

Only return false from bm1390_handle_trigger() when data ready is not
set, treating read errors as handled, as was already the case for a
failed temperature read. In bm1390_trigger_handler() return IRQ_NONE
without notifying the trigger in that case, and otherwise notify it and
return IRQ_HANDLED.

This is a case where the simple 'fix' may not be the ideal one.
The alternative would be to move the status check to the trigger
itself. Thus not trigger if the flag is not set.  That may have knock
on effects if that read must occur when other triggers are in use.

Cc: Matti Vaittinen <mazziesaccount@gmail.com>
Fixes: d07bf43d175a ("iio: pressure: rohm-bm1390: harden trigger handler against transient errors")
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
LLM found during rework for a more significant series.
For that I need consistency of return value and whether
iio_trigger_notify_done() is called.  This corner case fell out of that
requirement.
---
 drivers/iio/pressure/rohm-bm1390.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/pressure/rohm-bm1390.c b/drivers/iio/pressure/rohm-bm1390.c
index 7a6a16cffb66..6d4764b0b5f2 100644
--- a/drivers/iio/pressure/rohm-bm1390.c
+++ b/drivers/iio/pressure/rohm-bm1390.c
@@ -630,7 +630,10 @@ static bool bm1390_handle_trigger(struct iio_dev *idev)
 
 	/* DRDY is acked by reading status reg */
 	ret = regmap_read(data->regmap, BM1390_REG_STATUS, &status);
-	if (ret || !status)
+	if (ret)
+		return true;
+
+	if (!status)
 		return false;
 
 	dev_dbg(data->dev, "DRDY trig status 0x%x\n", status);
@@ -639,7 +642,7 @@ static bool bm1390_handle_trigger(struct iio_dev *idev)
 		ret = bm1390_pressure_read(data, &data->buf.pressure);
 		if (ret) {
 			dev_warn(data->dev, "sample read failed %d\n", ret);
-			return false;
+			return true;
 		}
 	}
 
@@ -662,12 +665,13 @@ static irqreturn_t bm1390_trigger_handler(int irq, void *p)
 {
 	struct iio_poll_func *pf = p;
 	struct iio_dev *idev = pf->indio_dev;
-	bool result;
 
-	result = bm1390_handle_trigger(idev);
+	if (!bm1390_handle_trigger(idev))
+		return IRQ_NONE;
+
 	iio_trigger_notify_done(idev->trig);
 
-	return IRQ_RETVAL(result);
+	return IRQ_HANDLED;
 }
 
 /* Get timestamps and wake the thread if we need to read data */

-- 
2.56.1

