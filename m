Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986462;
	b=YlQqL/4ESsMTei6TuhQRzeAX5SuBt4gtoVOqX2+cQQk4uVZnG3JaQ/3KC6Z+eNDWvU4r
	 CcYUdFa5w50NhX3N9udOTS1MGM7mMrLOml/GAiL+18U0Qlq2jqQq/ilsx0GMTb0PqInK0
	 +9nSNwTtU91bb8jJa5MV4dNYKb4JeBEKOul1kZQSKOmNYDdlohYk4ThBUb8OWg8y+Iwn4
	 2kkd10pz9MJjOP3A1tXFZtkU/3acEqI6wPC8WYEKUxolk5UvqpQ5407avPU7lWC6w8W+5
	 hcLUH7dCdh3mZBf/ZomzLWdLw0HJmHK/H3oBy3ddULWiecP6ttAh+RZuuIo+EEoZc/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986462;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JtxR7o6ko6ownS3+pZZeHzTevf/R++X+nQtfl69p8sI=;
	b=y9wjC6aZFA5oGJYUmaUN81cdT2LMsdj9hH4Zjl0fEeQPPZdHTX4XMd0UsrKZSgoAnUzl
	 3XJGR1XqX709n4j8gh8GgpHfnj2CNBQZQnS16G/cYVQza2+KzMhmsKT1ysS6krneBPntl
	 kF+AMqPjUTOCeg5BD/Ohyyt8yGxqZeR1L2PtQOTkl+cNGtgvpq3zAHC06+G3OwmFlC4vW
	 1QTNXlAkbMzoy6PpIJc8KnNv9yjC2bIWhBHjuMO2rOcWC/4SeNv2z+A8nGOj3Hy4ib8mk
	 NiacSZqtNdFnyWGeIn/Ju7Na/S61KzkUMYLJjm0r8MxhM8tJS4+C1eY2Ed3TyjwyGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2ZpkZgW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3F3606A31C
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2ZpkZgW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18FE61F00927;
	Sun, 29 Nov 2026 21:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986461;
	bh=JtxR7o6ko6ownS3+pZZeHzTevf/R++X+nQtfl69p8sI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h2ZpkZgWwAJeYfT/xOlCU3q6oLmEFoq7CKeufCGYpD5d3DTVapQA9ZJvm4h3fNjsY
	 e/9fWqIIHN1CPIhAAfsaq7bxR5QUzE4LYJa391K+6bManWULnwLrlwNeKFOkX0uDjd
	 5Wj7ve9scaOKwx+mNxV78WZYFzagXCjT1QJwJsekYSE7V7eWcWm2L82YmsS5dQzZZO
	 Ro3GCNLhHCgPmaD9BP2MoQ7bal2XMIylH0zyu4EMmlPKNzBNtOF0odPSVVm6YRmAzX
	 jlTlnP+3sXp7oEs+Q1gkTI07u5SA0+QuyQblvLg2roctuIOyXqy6iXXrx7FWDjYYdz
	 C6YhO/yMrYQ4Q==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:23 +0000
Subject: [PATCH 12/25] iio: light: si1145: return IRQ_NONE if no interrupt
 is flagged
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
Message-Id: <20261129-messing-fixes3323-v1-12-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1851;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=pC1WRUvYTt9Qt58wfj5+zK3UgG7C7lK5zkEkgAMHKdc=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPai7XmUgutde91GB5lGf5eMgOpzr3Ps6XGM
 gFYjQTCWauJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiIPLEAChWkGK/Va1n58IALX08dHv4Zpw7rhMx+JgXzil/rs+HCu
 2Q+YHqH9SHfxDWIpr8TCkYnxJZyrBBfkEALBix08W+YL0Nj7Hniydvfq1hQAYvqxm08l2JgW8pY
 FWhjSaAHlaqr2iaUwTVAPQtfr6jPAFFi+d+rLfKSxjoY1iHoqg3Jtw5oIDiKUcUXFKmjHd6pGwM
 BxoDE1jTW0qj5krDPlKPLUhInv0OEjOo4VTp1OdOETH9Vl9b9HsAIBrNPhXhfTuwlycvtPj2gBS
 q8iAXW4tryOiOYd49Mf3YXT720qJhDtyZwym6dX2u1MDJ/jpMOCQKJReSijyhnnf2WM63IxgXkJ
 OynZbPWTroNGtGGb+RfhFXZ+EOFNAa2NsSQ+CGblmO6heKkDngIyK2F7mLZYX32YlVV/Tc0TqpK
 /WQ4dMmyYHGoukuwaJePPxTO4wwAx2/qfRP5ezX90Mpo1AFAQbseZkcubab1GIfPdFdEzSS1o2L
 RJct6Q+Pp85zfXxUX08FPr5sDXUpopHqKYzhexm78dCrZKtHER0WMmYyvHRwCgknnHHx0LJ6tll
 3I39DVltI/M4AAsAbhYG8jTx370r4Tu3OZuAXGyH54ZBwUDedHGi3xVmChZ9eV808tCakwsL3CJ
 nviVMAzRcqjai/WCaKn8TWyHS/297RDfJcnszYQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

In autonomous mode the trigger handler reads the interrupt status
register and, if none of the interrupts the driver enables are flagged,
does nothing further. The interrupt did not come from this device, so
return IRQ_NONE rather than reporting it as handled, and don't tell the
trigger that the driver is done with it, as is appropriate for an
interrupt that was not handled.

This case can occur due to the use of iio_trigger_generic_data_poll rather
than the devices own trigger checking the interrupt status flag.

Fixes: ac45e57f1590 ("iio: light: Add driver for Silabs si1132, si1141/2/3 and si1145/6/7 ambient light, uv index and proximity sensors")
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
LLM found during large cleanup.

This one is a little odd so I would like people to look closely at it.
Possibly the better fix is the much more complex change to a
trigger with a threaded handler that checks the register before
call iio_trigger_poll_nested().  I'm nervous to do that without hardware
but will if people thing it is the right approach.

More generally one of the reworks that follows relies on the return
value to decide whether we are done with the trigger or not - so for
that I need a higher level of consistency than we have today.
---
 drivers/iio/light/si1145.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/light/si1145.c b/drivers/iio/light/si1145.c
index b160dd5dba86..6c909243f255 100644
--- a/drivers/iio/light/si1145.c
+++ b/drivers/iio/light/si1145.c
@@ -460,7 +460,7 @@ static irqreturn_t si1145_trigger_handler(int irq, void *private)
 		if (ret < 0)
 			goto done;
 		if (!(irq_status & SI1145_MASK_ALL_IE))
-			goto done;
+			return IRQ_NONE;
 	}
 
 	iio_for_each_active_channel(indio_dev, i) {

-- 
2.56.1

