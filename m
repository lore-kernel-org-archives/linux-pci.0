Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185304;
	b=SXZ5LLlfMzGpTVd/h4OM21Hg6TzyoitX+dREof7K0j28fx9lEY2ILn/nhQr1Ad53jZvd
	 qjShIZamH6UjwtI2WjObM9qlqHth9584RHpXGVb6Tddsyddn//ZN6U16uXymc0cem2OkL
	 z9689Tvu/rCBzc8SNInNlm+lVpmEjAs/Mw33kVI0CsHTIexoX1eus+fx4ZQAOGChuYRkm
	 3RW8fnZUwOjXBIvf3r6E8o1rBxQXHvHmjcWO+CmDCzCzmm62Kv+Fb2+Re72B6gsqLKEzF
	 W7/P3KTZNqQLrRAp6PkrUhE/+eNWMNWpks7aYsbcg3KyWhvoQIbcKdIikLZkbqBUmpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185304;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tWKhlMcn0WeiGye7kp7xKvVlMihVX2c7Y/BUOx7WEJw=;
	b=Bjw4TKXPHx8MUrAorB5baF3R8Q+Cq27E4jUpPiAkKOHEG4MI45WselXhxqrrCpjcyrvy
	 VBBLzoif8YAwqYRra1m8GmmUISOFDs/UINutGGLJ2zIT3FNlmFZ8uULZoeVK4846KFNLu
	 zc2Y6AYAKoRJUD83NeFkpdcoVXmQnafUVHKvc+hBuNGixC2squx8U9lcFxen9h/YK0SnJ
	 wKUBj1xfOaeGWyxzAvgKhnOalji2Fhkq6VetPnFGqBG6xU6GsWBxTknTncfTS075pk3nE
	 qfzJ+A632lomndY9XIEYJfb+zwiVPVCT3zpWhpMBbyz968voSBcAuHniBryKV+JY1mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc95C4fz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E837606A6AB;
	Sun, 13 Dec 2026 18:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc95C4fz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3402A1F00936;
	Sun, 13 Dec 2026 18:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185303;
	bh=tWKhlMcn0WeiGye7kp7xKvVlMihVX2c7Y/BUOx7WEJw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Mc95C4fz/xJfVoqQxc46q2Nz7uGwWDbArw1osOXSSbue5L1WvcPeEqYleR/iTjTlI
	 LomLRUFG4jJ+d3zsTqM7luRAVnLnd/mZOccZpl7i/VlKfq2MQkpA9QMELXPhYam9wg
	 +462NezEIizdk9SUr5MnzYIWSbwtdfEX0d1Cmx3qfQ9pKbSNHnLIaobTqcOb+ppLio
	 1oFF5RM6ENsNS1tg7IranuCmJbxajRIp7eqwCzsEmwFn2dT0Go3YHOGEABUh22k0jP
	 KCG7axSN1PZotpAv9zCwa3ma1Vpg8z41OSR44hZSCdqK+4tSM+MZFcRXIM/HCzDoom
	 sQYiTywreLgCQ==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/18] selftests/liveupdate: Run tests in
 subdirectories from run-vmtests.sh
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-10-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-10-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527477.320979.5511363096538140929.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=478; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Ig9ZMnMRlgxkrxDsPEgYQ+TUNey3c+ToYbdYgIzRIb8=;
 b=kA0DAAoBu3coTNtzet4ByyZiAGse3wHIEjxkFwNvRo5sJAJtOXNinkQJUR/LL0Bssw5Xm1PBR
 4kCMwQAAQoAHRYhBEExqpPstG8a8H82Yrt3KEzbc3reBQJrHt8BAAoJELt3KEzbc3rezmoP/0K/
 RCxUwQ3SFfQQ+Lyaf5n4GYPRLFBIgIG6qA3laAceZPuAYdjlZUACZJy9Ry5P/ZmF0AjIW2pPllI
 rnN7sxtu5Ovljvor8IBaWqtVQbFBX0DEWR1EJBsdg/4vp3HvOA31N6BhqWuiBW8o5NieK/iLpVD
 0VcrhqWvO5XlOJ9NlemYkYUc7x5J3DqTqaZCnQ5yssj9sBFZ9ssxcebXM0WRGZfCyB1iNfDZMiL
 D+5jQWUWpkXdM8XCIwCNGYdg62TBFpxOI9DYq3xjfrko3QanF/8YYqgGybwWgqz3qvsgAAPLSuU
 z/oc9Wl4EPlR8gSsET/BY7799Q/ZFxl5tpE+fgMzwMyrPEM+Ik2vv3BSOMTBplBoxl+8KOi1nY1
 lExdyJCK6EysHwRym2z1uPFPlRrXw5GGyQVLtVKNwRUzRE9IW25pYvWalyRPPapTRjTj4Q/9HRg
 7XAcpotW4vapazbn4WT7Ao9Rb79RYfTpD8za1O/Vr4fLNHFgB7ewqqLqCJ2+cEq2/gfoCghChA7
 rFDlJPAELQmh0xVYbLEjShrkT5bvRXYuMAde/7UaubqGauTequonB50tdaUWIEJAFFes9Zh1aUw
 WUY50OToLR/fHa2JTXu9x9St5JJNO/uYYdrxFyYw/kMzkLTzh4YcG2Poga7m4uHDqTM5XVP+uRF
 MxKJr
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:46 +0000, David Matlack <dmatlack@google.com> wrote:
> Make run-vmtests.sh also run every test defined by a
> <dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
> added without changing the list of tests in run-vmtests.sh.
> 
> Replace slashes in test names with underscores when naming log files,
> since such test names include the subdirectory.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

